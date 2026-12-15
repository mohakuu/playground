from rest_framework import routers

from api.v1.views import GroupView, TagView, TaskView, UserView

api_router = routers.DefaultRouter()
api_router.register(r"users", UserView)
api_router.register(r"groups", GroupView)
api_router.register(r"tags", TagView)
api_router.register(r"tasks", TaskView)
