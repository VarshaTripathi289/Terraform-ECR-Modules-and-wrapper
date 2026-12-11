
#!/bin/bash

echo "======================================"
echo "       AWS ECR REPOSITORY SETUP"
echo "======================================"

# Repository selection
echo ""
echo "Select the type of ECR repository:"
echo "1. Private ECR"
echo "2. Public ECR"

read -p "Enter your choice (1/2): " repo_choice

case $repo_choice in
  1)
    REPO_TYPE="private"
    echo ""
    echo "You selected PRIVATE ECR."
    echo "Private ECR repository will be created."

    # Ask mutability only for Private ECR
    echo ""
    echo "Select Image Tag Mutability:"
    echo "1. Mutable"
    echo "2. Immutable"

    read -p "Enter your choice (1/2): " tag_choice

    case $tag_choice in
      1) TAG_TYPE="MUTABLE" ;;
      2) TAG_TYPE="IMMUTABLE" ;;
      *)
        echo "Invalid tag selection!"
        exit 1
        ;;
    esac
    ;;

  2)
    REPO_TYPE="public"
    TAG_TYPE=""

    echo ""
    echo "You selected PUBLIC ECR."
    echo "Public ECR repository will be created."
    echo ""
    echo "Note: Public ECR does not expose tag"
    echo "mutability configuration in this Terraform resource."
    echo "Mutable/Immutable selection is skipped."
    ;;

  *)
    echo "Invalid repository selection!"
    exit 1
    ;;
esac

# Image scanning
echo ""
echo "Enable Image Scanning?"
echo "1. Yes"
echo "2. No"

read -p "Enter your choice (1/2): " scan_choice

case $scan_choice in
  1) SCAN=true ;;
  2) SCAN=false ;;
  *)
    echo "Invalid scanning selection!"
    exit 1
    ;;
esac

# Repository name
echo ""
read -p "Enter ECR Repository Name: " REPO_NAME

if [[ -z "$REPO_NAME" ]]; then
  echo "Repository name cannot be empty!"
  exit 1
fi

# Configuration summary
echo ""
echo "======================================"
echo "       FINAL CONFIGURATION"
echo "======================================"

echo "Repository Name : $REPO_NAME"
echo "Repository Type : $REPO_TYPE"

if [[ "$REPO_TYPE" == "private" ]]; then
  echo "Tag Mutability  : $TAG_TYPE"
else
  echo "Tag Mutability  : Not configurable"
fi

echo "Image Scanning  : $SCAN"

echo "======================================"

read -p "Do you want to create this repository? (yes/no): " confirm

if [[ "$confirm" != "yes" ]]; then
  echo "Deployment cancelled!"
  exit 0
fi

# Terraform execution
terraform init || exit 1

if [[ "$REPO_TYPE" == "private" ]]; then

  terraform apply \
    -var="repository_name=$REPO_NAME" \
    -var="repository_type=$REPO_TYPE" \
    -var="image_tag_mutability=$TAG_TYPE" \
    -var="scan_on_push=$SCAN"

else

  terraform apply \
    -var="repository_name=$REPO_NAME" \
    -var="repository_type=$REPO_TYPE" \
    -var="scan_on_push=$SCAN"

fi

