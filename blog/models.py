from django.db import models
from ckeditor_uploader.fields import RichTextUploadingField


# Create your models here.

class Post(models.Model):
    title = models.CharField(max_length=200)
    content = RichTextUploadingField()
    author = models.CharField(max_length=100)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)
    photo = models.ImageField(upload_to='posts/%Y/%m/%d', blank=True, null=True)

    def __str__(self):
        return self.title
