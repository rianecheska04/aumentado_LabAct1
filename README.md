# Uplotech

## Lab Activity 1A: Discussion

I used `Image.asset()` to display the picture in a post. I also made it optional using `if (imageAsset != null)`, so if a post has a picture, it will show. If it doesn't have one, the picture won't appear. This way, the same newsfeed card can be used for posts with or without images.

## Lab Activity 2A: Discussion

### 1. How did you manage the posts and notifications efficiently?

I used `ListView.builder()` to display multiple posts and notifications. For the newsfeed, I created a list of 10 posts with different names, dates, descriptions, likes, and images. For the notification screen, I created a list of 20 notifications. This makes the content easier to organize and display in a scrollable list.

### 2. How did you implement the enhancements?

I added several enhancements to the application. I changed the application name to Uplotech and updated the color palette using the Sunset Glow theme. I also made the AppBar title change depending on the selected screen. I added a Profile tab to the bottom navigation bar and created a profile screen. The newsfeed also supports different profile pictures and optional post images. I also connected each notification to the corresponding user's profile picture to make the notification screen more personalized.

### 3. What challenges did you encounter and how did you solve them?

One challenge was organizing multiple posts and notifications without creating each widget manually. I solved this by using `ListView.builder()` to generate the items from a list of data. I also had to make sure the correct screen appeared when selecting an item from the bottom navigation bar. I solved this by updating the selected index and displaying the corresponding screen.