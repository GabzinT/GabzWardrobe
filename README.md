# GabzWardrobe
Figura minecraft mod script for swapping outfits
# Setup

## 1. Add "resources" to your avatar.json file
<img width="699" height="274" alt="image" src="https://github.com/user-attachments/assets/adaee744-bde6-4955-bf29-fd56938ed728" />

###### On this example, "vanity" and "customItems" are folders i have inside my avatar's main folder.
###### ( keep the "**.png" )

## 2. Write down which modelParts of your model should have it's textures swapped
<img width="459" height="116" alt="image" src="https://github.com/user-attachments/assets/84bb2716-0480-4600-84f7-2231a31945f9" />

### Keep in mind that all children modelParts are also affected!

## 3. Create your outfit entries and add the image files
<img width="856" height="98" alt="image" src="https://github.com/user-attachments/assets/acb54446-6119-4eef-af39-2055dde59181" />

#### add the files to the respective folder you defined on the entry

No file extension required. So if your file is "outfit.png", just write "outfit" on the entry.

## 4. Define your personal variables
<img width="551" height="98" alt="image" src="https://github.com/user-attachments/assets/c1becae4-002f-4dfa-99ef-11f5f5cf2e7d" />

```main_action_wheel_page_name``` is the name of the Action Wheel page the wardrobe will be added to.

```use_secondary_texture``` makes the script apply the outfits on the secondary texture layer instead.
