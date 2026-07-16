export default {
  path: "/page4",
  redirect:"/page4/index",
  meta: {
    title: "旅游游客分析"
  },
  children: [
    {
      path: "/page4/index",
      name: "page4",
      component: () => import("@/views/page4/index.vue"),
      meta: {
        title: "旅游游客分析"
      }
    }
  ]
};
