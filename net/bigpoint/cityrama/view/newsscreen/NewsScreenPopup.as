package net.bigpoint.cityrama.view.newsscreen
{
   import com.greensock.TweenMax;
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.ItemClickEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.graphics.GradientEntry;
   import mx.graphics.LinearGradient;
   import mx.graphics.SolidColor;
   import mx.graphics.SolidColorStroke;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.newsscreen.components.BubblePagingItemRenderer;
   import net.bigpoint.cityrama.view.newsscreen.vo.NewsScreenSlideVo;
   import net.bigpoint.cityrama.view.newsscreen.vo.NewsscreenPopupVo;
   import net.bigpoint.cityrama.view.quest.ui.skin.BubblePagingListSkin;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   import spark.components.VScrollBar;
   import spark.events.IndexChangeEvent;
   import spark.primitives.Line;
   import spark.primitives.Rect;
   
   use namespace mx_internal;
   
   public class NewsScreenPopup extends PaperPopupWindow implements IBindingClient
   {
      private static const SLIDE_DURATION:int = 4;
      
      private static const SLIDE_ANIMATION_DURATION:int = 1;
      
      public static const SHOW_FORUM:String = "SHOW_FORUM";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         SLIDE_DURATION = 4;
         if(!(_loc2_ && _loc1_))
         {
            SLIDE_ANIMATION_DURATION = 1;
            if(!(_loc2_ && _loc1_))
            {
               SHOW_FORUM = "SHOW_FORUM";
               if(_loc2_ && NewsScreenPopup)
               {
               }
            }
         }
         §§goto(addr83);
      }
      
      public static const OPEN_LINK:String = "OPEN_LINK";
      
      if(_loc1_)
      {
         _skinParts = {
            "moveArea":false,
            "closeButton":false,
            "controlBarGroup":false,
            "contentGroup":false,
            "backButton":false,
            "tabBar":false,
            "sideMenu":false,
            "titleDisplay":false
         };
      }
      addr83:
      
      private var _1389200807bigGfx:BriskMCDynaLib;
      
      private var _623702286bigGfxOld:BriskMCDynaLib;
      
      private var _1781625235buttonGroup:HGroup;
      
      private var _78821332buttonToForum:MultistateButton;
      
      private var _972546791buttonToLink:MultistateButton;
      
      private var _223781260detailFlavourLabel:LocaLabel;
      
      private var _1760597841detailHeadlineLabel:LocaLabel;
      
      private var _1302042186pagingList:List;
      
      private var _417762822scrollBar:VScrollBar;
      
      private var _2043238322scrollGroup:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:NewsscreenPopupVo;
      
      private var _dataDirty:Boolean;
      
      private var _mouseIsOver:Boolean;
      
      private var _tween:TweenMax;
      
      private var _slideTween:TweenMax;
      
      private var _slideTweenOld:TweenMax;
      
      private var _headlineTween:TweenMax;
      
      private var _scrollGroupTween:TweenMax;
      
      private var _buttonGroupTween:TweenMax;
      
      private var _newIndex:int = -1;
      
      private var _oldIndex:int = -1;
      
      private var _disposing:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function NewsScreenPopup()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_ || _loc2_)
         {
            §§push(null);
            if(!(_loc3_ && _loc3_))
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc4_)
               {
                  addr179:
                  §§push(§§newactivation());
                  if(_loc4_ || _loc3_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_newsscreen_NewsScreenPopupWatcherSetupUtil");
                  if(_loc4_)
                  {
                     addr186:
                     §§push(§§newactivation());
                     if(!(_loc3_ && _loc1_))
                     {
                        §§pop().§§slot[5]["init"](null);
                        if(_loc4_)
                        {
                           addr206:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return NewsScreenPopup[param1];
                           },bindings,watchers);
                           if(_loc4_)
                           {
                              addr217:
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(!_loc3_)
                              {
                                 addr234:
                                 mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                 if(_loc3_ && _loc2_)
                                 {
                                 }
                                 addr261:
                                 this.mxmlContentFactory = new DeferredInstanceFromFunction(this._NewsScreenPopup_Array1_c);
                                 if(_loc4_)
                                 {
                                    this.addEventListener("creationComplete",this.___NewsScreenPopup_PaperPopupWindow1_creationComplete);
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       addr281:
                                       this.addEventListener("rollOver",this.___NewsScreenPopup_PaperPopupWindow1_rollOver);
                                       if(_loc4_)
                                       {
                                          addr288:
                                          this.addEventListener("rollOut",this.___NewsScreenPopup_PaperPopupWindow1_rollOut);
                                          if(_loc3_)
                                          {
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                        }
                        §§push(§§newactivation());
                     }
                     §§pop().§§slot[4] = 0;
                  }
                  addr299:
                  loop0:
                  while(true)
                  {
                     §§push(§§newactivation());
                     loop1:
                     while(true)
                     {
                        §§push(§§pop().§§slot[4]);
                        while(true)
                        {
                           §§push(§§newactivation());
                           while(true)
                           {
                              if(§§pop() < §§pop().§§slot[1].length)
                              {
                                 Binding(bindings[i]).execute();
                                 if(!_loc4_)
                                 {
                                    continue loop0;
                                 }
                                 §§push(§§newactivation());
                                 if(!_loc4_)
                                 {
                                    continue loop1;
                                 }
                                 §§push(§§pop().§§slot[4]);
                                 if(_loc3_)
                                 {
                                    break;
                                 }
                                 §§push(uint(§§pop() + 1));
                                 if(!(_loc4_ || _loc1_))
                                 {
                                    break;
                                 }
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                    continue;
                                 }
                                 §§pop().§§slot[4] = §§pop();
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    continue loop0;
                                 }
                              }
                              return;
                           }
                        }
                     }
                  }
               }
               this.styleName = "newsScreen";
               if(_loc4_)
               {
                  §§goto(addr261);
               }
               §§goto(addr299);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && _loc1_))
            {
               this.mx_internal::_bindings = [];
               if(!(_loc3_ && _loc3_))
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_ || _loc2_)
                     {
                     }
                     §§goto(addr217);
                  }
               }
               this.mx_internal::_bindingsBeginWithWord = {};
               if(!(_loc3_ && _loc1_))
               {
                  super();
                  if(_loc4_ || Boolean(this))
                  {
                     mx_internal::_document = this;
                     if(_loc4_ || _loc1_)
                     {
                     }
                     §§goto(addr234);
                  }
                  §§goto(addr288);
               }
               §§goto(addr299);
            }
            §§push(§§newactivation());
            if(!_loc3_)
            {
               §§pop().§§slot[1] = this._NewsScreenPopup_bindingsSetup();
               if(_loc4_ || _loc2_)
               {
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§pop().§§slot[2] = [];
                     if(_loc4_ || _loc1_)
                     {
                        §§push(§§newactivation());
                        if(_loc4_)
                        {
                        }
                     }
                     §§goto(addr281);
                  }
                  §§goto(addr179);
               }
            }
            §§goto(addr186);
         }
         §§pop().§§slot[3] = this;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_watcherSetupUtil == null)
            {
               if(_loc4_ || _loc1_)
               {
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr179);
                  }
                  §§goto(addr186);
               }
               §§goto(addr281);
            }
            §§goto(addr206);
         }
         §§goto(addr217);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            NewsScreenPopup._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
            }
            §§goto(addr42);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc3_ && _loc3_))
            {
               addr42:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.buttonToForum.label = LocaUtils.getString("rcl.newsscreens.layer","rcl.newsscreens.layer.button.toForum.capital");
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr43);
         }
         this.addEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveHandler);
         addr43:
      }
      
      public function setData(param1:NewsscreenPopupVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            if(param1 != null)
            {
               if(_loc2_)
               {
               }
               addr42:
               invalidateProperties();
            }
            §§goto(addr44);
         }
         this._data = param1;
         if(!_loc3_)
         {
            this._dataDirty = true;
            if(_loc2_)
            {
            }
            addr44:
            return;
         }
         §§goto(addr42);
      }
      
      override protected function commitProperties() : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc1_:int = 0;
         var _loc2_:ArrayCollection = null;
         var _loc3_:ArrayCollection = null;
         var _loc4_:NewsScreenSlideVo = null;
         if(!_loc8_)
         {
            super.commitProperties();
            if(!_loc8_)
            {
               if(this._dataDirty)
               {
                  if(_loc7_)
                  {
                  }
               }
               §§goto(addr203);
            }
            this._dataDirty = false;
         }
         _loc2_ = new ArrayCollection();
         _loc3_ = new ArrayCollection();
         for each(_loc4_ in this._data.slides)
         {
            if(_loc7_ || Boolean(_loc3_))
            {
               _loc2_.addItem(++_loc1_);
               if(!(_loc8_ && Boolean(_loc3_)))
               {
                  _loc3_.addItem(_loc4_);
               }
            }
         }
         if(_loc7_ || Boolean(this))
         {
            this.pagingList.dataProvider = _loc2_;
            if(_loc7_ || Boolean(_loc2_))
            {
               this.pagingList.selectedIndex = 0;
               if(_loc7_ || Boolean(_loc1_))
               {
                  if(this._data.slides.length > 1)
                  {
                     if(_loc7_ || Boolean(_loc2_))
                     {
                     }
                  }
                  else
                  {
                     this.pagingList.visible = this.pagingList.includeInLayout = false;
                     if(!_loc8_)
                     {
                        addr189:
                        this.scrollGroup.maxHeight = 80;
                        if(!_loc8_)
                        {
                           addr195:
                           this.scrollGroup.height = 80;
                           if(_loc8_)
                           {
                           }
                        }
                     }
                  }
                  addr201:
                  this.displaySlide();
               }
            }
            this.scrollGroup.maxHeight = 65;
            if(!(_loc8_ && Boolean(_loc1_)))
            {
               this.scrollGroup.height = 65;
               if(_loc7_)
               {
                  this._tween = TweenMax.delayedCall(SLIDE_DURATION,this.changeSlide);
                  if(_loc8_ && Boolean(_loc2_))
                  {
                  }
               }
               else
               {
                  §§goto(addr195);
               }
            }
            else
            {
               §§goto(addr189);
            }
            §§goto(addr201);
         }
         addr203:
      }
      
      private function handlePagingChanged(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this._disposing)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  return;
               }
               §§goto(addr70);
            }
            else
            {
               TweenMax.killDelayedCallsTo(this.changeSlide);
               if(!(_loc2_ && Boolean(param1)))
               {
                  if(param1)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr70);
               }
            }
            addr79:
            this._tween = TweenMax.delayedCall(SLIDE_DURATION,this.changeSlide);
            §§goto(addr70);
         }
         this._newIndex = this.pagingList.selectedIndex;
         if(!_loc2_)
         {
            addr70:
            this.displaySlide();
            if(_loc3_ || Boolean(this))
            {
            }
            return;
         }
         §§goto(addr79);
      }
      
      private function changeSlide() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            §§push(this._disposing);
            if(_loc4_)
            {
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     return;
                  }
                  addr103:
                  this.handlePagingChanged();
               }
               else
               {
                  §§push(this._mouseIsOver);
               }
               §§goto(addr105);
            }
            if(!§§pop())
            {
               if(!_loc3_)
               {
                  this._newIndex = this.pagingList.selectedIndex + 1;
                  if(_loc4_)
                  {
                     if(this.pagingList.selectedIndex < this._data.slides.length - 1)
                     {
                        if(_loc4_ || _loc3_)
                        {
                           var _loc1_:* = this.pagingList;
                           var _loc2_:* = _loc1_.selectedIndex + 1;
                           if(!_loc3_)
                           {
                              _loc1_.selectedIndex = _loc2_;
                           }
                           if(_loc4_ || Boolean(this))
                           {
                           }
                        }
                     }
                     else
                     {
                        this.pagingList.selectedIndex = 0;
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  §§goto(addr103);
               }
            }
            addr105:
            return;
         }
         §§goto(addr103);
      }
      
      private function displaySlide() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:* = 0;
         if(_loc3_)
         {
            §§push(this._disposing);
            if(!_loc4_)
            {
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     return;
                  }
                  §§goto(addr466);
               }
               else
               {
                  §§push(this._oldIndex);
                  if(_loc3_ || _loc3_)
                  {
                     §§push(-1);
                     if(!(_loc4_ && Boolean(_loc1_)))
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc3_)
                        {
                        }
                        §§goto(addr317);
                     }
                     addr406:
                     if(§§pop() < §§pop())
                     {
                        if(_loc3_ || _loc2_)
                        {
                           addr414:
                           §§push(this.bigGfx);
                           if(!(_loc4_ && _loc2_))
                           {
                              §§goto(addr423);
                           }
                           §§goto(addr443);
                        }
                        §§goto(addr540);
                     }
                     else
                     {
                        §§push(this.bigGfx);
                     }
                     §§goto(addr442);
                  }
                  addr197:
                  _loc1_ = §§pop();
                  if(!(_loc4_ && _loc3_))
                  {
                     addr207:
                     var _loc2_:Boolean;
                     this.bigGfxOld.includeInLayout = _loc2_ = true;
                     this.bigGfxOld.visible = _loc2_;
                     addr205:
                     if(!(_loc4_ && Boolean(_loc1_)))
                     {
                        this._slideTweenOld = TweenMax.to(this.bigGfxOld,SLIDE_ANIMATION_DURATION,{"x":_loc1_});
                        if(!(_loc4_ && Boolean(this)))
                        {
                           addr240:
                           §§push(this.bigGfx);
                           if(!_loc4_)
                           {
                              §§pop().dynaLibName = this._data.slides[this.pagingList.selectedIndex].gfxId.toString();
                              if(!(_loc4_ && _loc2_))
                              {
                                 §§push(this.bigGfx);
                                 if(_loc3_ || Boolean(_loc1_))
                                 {
                                 }
                                 §§goto(addr423);
                              }
                              §§goto(addr518);
                           }
                           §§push("news");
                           if(_loc3_ || Boolean(this))
                           {
                              §§push(§§pop() + this._data.slides[this.pagingList.selectedIndex].gfxId);
                           }
                           §§pop().dynaMCSourceName = §§pop();
                           if(!_loc4_)
                           {
                              §§push(this._oldIndex);
                              if(_loc3_ || _loc3_)
                              {
                                 §§push(-1);
                                 if(!_loc4_)
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       addr317:
                                       §§push(!§§pop());
                                       if(_loc3_ || Boolean(this))
                                       {
                                          addr325:
                                          if(§§pop())
                                          {
                                             if(_loc3_ || Boolean(this))
                                             {
                                                addr334:
                                                §§pop();
                                                addr385:
                                                if(_loc3_)
                                                {
                                                   addr339:
                                                   §§push(this._data.slides.length > 1);
                                                }
                                                §§push(this._slideTween);
                                                if(_loc3_)
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc3_ || _loc2_)
                                                      {
                                                         §§push(this._slideTween);
                                                      }
                                                      §§goto(addr565);
                                                   }
                                                }
                                                §§pop().kill();
                                                if(_loc4_)
                                                {
                                                }
                                                addr451:
                                                this._slideTween = TweenMax.to(this.bigGfx,SLIDE_ANIMATION_DURATION,{
                                                   "x":0,
                                                   "onComplete":this.slideAnimationCompleted
                                                });
                                                if(!_loc4_)
                                                {
                                                   addr466:
                                                   §§push(this._scrollGroupTween);
                                                   if(!(_loc4_ && _loc2_))
                                                   {
                                                      if(§§pop())
                                                      {
                                                         addr504:
                                                         if(_loc3_ || _loc2_)
                                                         {
                                                            §§push(this._scrollGroupTween);
                                                         }
                                                         this._scrollGroupTween = TweenMax.to(this.scrollGroup,SLIDE_ANIMATION_DURATION - 0.1,{"alpha":0});
                                                         if(_loc3_)
                                                         {
                                                            addr518:
                                                            §§push(this._headlineTween);
                                                            if(!_loc4_)
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  §§goto(addr565);
                                                               }
                                                               §§goto(addr540);
                                                            }
                                                            §§pop().kill();
                                                            if(!(_loc4_ && Boolean(_loc1_)))
                                                            {
                                                               addr540:
                                                               this.detailHeadlineLabel.alpha = 1;
                                                               if(_loc3_ || Boolean(_loc1_))
                                                               {
                                                               }
                                                            }
                                                            §§goto(addr565);
                                                         }
                                                         this._headlineTween = TweenMax.to(this.detailHeadlineLabel,SLIDE_ANIMATION_DURATION - 0.1,{"alpha":0});
                                                         if(_loc3_)
                                                         {
                                                            §§goto(addr565);
                                                         }
                                                         §§goto(addr577);
                                                      }
                                                      §§goto(addr493);
                                                   }
                                                   §§pop().kill();
                                                   if(!(_loc4_ && Boolean(this)))
                                                   {
                                                      addr493:
                                                      this.scrollGroup.alpha = 1;
                                                      if(!(_loc4_ && Boolean(this)))
                                                      {
                                                         §§goto(addr504);
                                                      }
                                                      addr565:
                                                      if(_loc3_ || Boolean(_loc1_))
                                                      {
                                                         addr530:
                                                         §§push(this._headlineTween);
                                                      }
                                                      §§push(this._buttonGroupTween);
                                                      if(!_loc4_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            §§goto(addr614);
                                                         }
                                                      }
                                                      §§pop().kill();
                                                      if(_loc4_ && _loc3_)
                                                      {
                                                      }
                                                      this._buttonGroupTween = TweenMax.to(this.buttonGroup,SLIDE_ANIMATION_DURATION - 0.1,{"alpha":0});
                                                      if(_loc3_)
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr614);
                                                }
                                                §§goto(addr504);
                                             }
                                          }
                                       }
                                       if(§§pop())
                                       {
                                          if(_loc3_)
                                          {
                                             addr442:
                                             §§push(this.bigGfx);
                                             if(!(_loc4_ && Boolean(_loc1_)))
                                             {
                                                §§push(this.bigGfx);
                                                if(_loc3_)
                                                {
                                                   §§push(§§pop().dynaLibName);
                                                   if(!(_loc4_ && Boolean(_loc1_)))
                                                   {
                                                      §§pop().dynaLibName = §§pop();
                                                      if(_loc3_ || Boolean(_loc1_))
                                                      {
                                                         addr423:
                                                         §§push(this.bigGfx);
                                                         if(!_loc4_)
                                                         {
                                                            §§push(this.bigGfx);
                                                         }
                                                         §§push(724);
                                                         if(_loc3_ || _loc3_)
                                                         {
                                                            §§pop().x = §§pop();
                                                            if(_loc3_ || _loc2_)
                                                            {
                                                               addr439:
                                                               §§goto(addr451);
                                                            }
                                                            §§goto(addr540);
                                                         }
                                                         else
                                                         {
                                                            addr443:
                                                            §§pop().x = §§pop();
                                                            if(!(_loc4_ && _loc3_))
                                                            {
                                                               §§goto(addr451);
                                                            }
                                                         }
                                                         §§goto(addr614);
                                                      }
                                                      §§goto(addr493);
                                                   }
                                                   addr382:
                                                   §§pop().dynaMCSourceName = §§pop();
                                                   if(!_loc4_)
                                                   {
                                                      §§goto(addr385);
                                                   }
                                                   §§goto(addr530);
                                                }
                                                §§goto(addr382);
                                                §§push(§§pop().dynaMCSourceName);
                                             }
                                             §§goto(addr443);
                                             §§push(-724);
                                          }
                                          §§goto(addr504);
                                       }
                                       else
                                       {
                                          this.setTexts();
                                          if(!_loc4_)
                                          {
                                             §§goto(addr614);
                                          }
                                       }
                                       §§goto(addr614);
                                    }
                                    §§goto(addr334);
                                 }
                                 §§goto(addr406);
                              }
                              addr404:
                              §§goto(addr406);
                              §§push(this._newIndex);
                           }
                           §§goto(addr334);
                        }
                        §§goto(addr614);
                     }
                     §§goto(addr439);
                  }
               }
               §§goto(addr587);
            }
            §§push(!§§pop());
            if(!_loc4_)
            {
               §§push(§§pop());
               if(!_loc4_)
               {
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        §§pop();
                        if(!(_loc4_ && _loc3_))
                        {
                           §§push(this._data);
                           if(_loc3_ || Boolean(_loc1_))
                           {
                              §§push(§§pop().slides.length > 1);
                              if(_loc4_)
                              {
                              }
                              §§goto(addr317);
                           }
                           §§goto(addr339);
                        }
                        addr177:
                        §§push(-724);
                        if(!_loc4_)
                        {
                           _loc1_ = §§pop();
                           if(!(_loc4_ && Boolean(_loc1_)))
                           {
                              §§goto(addr205);
                           }
                           §§goto(addr334);
                        }
                        else
                        {
                           §§goto(addr197);
                        }
                        if(_loc3_)
                        {
                           §§goto(addr565);
                        }
                        §§goto(addr614);
                     }
                     §§goto(addr325);
                  }
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        §§push(this.bigGfxOld);
                        if(_loc3_ || _loc3_)
                        {
                           §§push(this.bigGfx);
                           if(_loc3_ || _loc2_)
                           {
                              §§push(§§pop().dynaLibName);
                              if(_loc3_ || Boolean(this))
                              {
                                 §§pop().dynaLibName = §§pop();
                                 if(!_loc4_)
                                 {
                                    §§push(this.bigGfxOld);
                                    if(!_loc4_)
                                    {
                                       §§push(this.bigGfx);
                                    }
                                 }
                                 §§goto(addr530);
                              }
                              §§goto(addr123);
                           }
                           addr123:
                           §§pop().dynaMCSourceName = §§pop();
                           if(!_loc4_)
                           {
                              §§push(this._slideTweenOld);
                              if(_loc3_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc3_)
                                    {
                                       §§push(this._slideTweenOld);
                                    }
                                    §§goto(addr493);
                                 }
                                 addr143:
                                 §§push(this.bigGfxOld);
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr207);
                              }
                              §§pop().kill();
                              if(_loc3_ || _loc3_)
                              {
                                 §§goto(addr143);
                              }
                              §§goto(addr414);
                           }
                           addr614:
                           if(!(_loc4_ && _loc3_))
                           {
                              addr577:
                              §§push(this._buttonGroupTween);
                           }
                           this._oldIndex = this.pagingList.selectedIndex;
                           return;
                           §§push(§§pop().dynaMCSourceName);
                        }
                        §§pop().x = 0;
                        if(_loc3_ || Boolean(this))
                        {
                           §§push(this._oldIndex);
                           if(!_loc4_)
                           {
                              §§push(this._newIndex);
                              if(_loc3_ || _loc3_)
                              {
                                 if(§§pop() < §§pop())
                                 {
                                    if(!(_loc4_ && _loc2_))
                                    {
                                       §§goto(addr177);
                                    }
                                    §§goto(addr207);
                                 }
                                 else
                                 {
                                    §§push(724);
                                    if(_loc4_ && Boolean(_loc1_))
                                    {
                                    }
                                 }
                                 §§goto(addr404);
                              }
                              §§goto(addr406);
                           }
                           §§goto(addr197);
                        }
                        §§goto(addr577);
                     }
                     §§goto(addr614);
                  }
                  §§goto(addr240);
               }
               §§goto(addr325);
            }
            §§goto(addr334);
         }
         §§goto(addr404);
         §§push(this._oldIndex);
      }
      
      private function setTexts() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(§§findproperty(title));
            §§push(LocaUtils);
            §§push("rcl.newsscreens");
            §§push("rcl.newsscreens.");
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§pop() + this._data.slides[this.pagingList.selectedIndex].localeId);
               if(_loc1_ || _loc2_)
               {
               }
               addr44:
               §§pop().title = §§pop().getString(§§pop(),§§pop());
               if(_loc1_ || Boolean(this))
               {
                  §§push(this.detailHeadlineLabel);
                  §§push(LocaUtils);
                  §§push("rcl.newsscreens");
                  §§push("rcl.newsscreens.");
                  if(_loc1_)
                  {
                     §§push(§§pop() + this._data.slides[this.pagingList.selectedIndex].localeId);
                     if(_loc1_ || _loc1_)
                     {
                        §§push(§§pop() + ".header");
                     }
                  }
                  §§pop().text = §§pop().getString(§§pop(),§§pop());
                  if(_loc1_)
                  {
                     §§push(this.detailFlavourLabel);
                     §§push(LocaUtils);
                     §§push("rcl.newsscreens");
                     §§push("rcl.newsscreens.");
                     if(_loc1_ || Boolean(this))
                     {
                        §§push(§§pop() + this._data.slides[this.pagingList.selectedIndex].localeId);
                        if(_loc1_)
                        {
                           §§push(§§pop() + ".flavour");
                        }
                     }
                     §§pop().text = §§pop().getString(§§pop(),§§pop());
                     if(_loc1_)
                     {
                     }
                  }
                  §§goto(addr157);
               }
            }
            §§goto(addr44);
            §§push(§§pop() + ".title.capital");
         }
         §§push(this.buttonToLink);
         §§push(LocaUtils);
         §§push("rcl.newsscreens.layer");
         §§push("rcl.newsscreens.layer.button.");
         if(_loc1_ || _loc1_)
         {
            §§push(§§pop() + this._data.slides[this.pagingList.selectedIndex].buttonLabelIdentifier);
            if(_loc1_ || _loc1_)
            {
            }
            §§goto(addr155);
         }
         addr155:
         §§pop().label = §§pop().getString(§§pop(),§§pop());
         addr157:
         §§pop() + ".capital";
      }
      
      private function slideAnimationCompleted() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            var _loc1_:Boolean;
            this.bigGfxOld.includeInLayout = _loc1_ = false;
            this.bigGfxOld.visible = _loc1_;
            if(_loc2_)
            {
               this.setTexts();
               if(!(_loc3_ && _loc2_))
               {
                  this.scrollGroup.alpha = 0;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.detailHeadlineLabel.alpha = 0;
                     if(_loc2_ || _loc1_)
                     {
                     }
                     addr186:
                     this._buttonGroupTween.kill();
                     addr184:
                     if(!_loc3_)
                     {
                        addr189:
                        this._buttonGroupTween = TweenMax.to(this.buttonGroup,SLIDE_ANIMATION_DURATION * 0.5,{"alpha":1});
                     }
                     §§goto(addr201);
                  }
                  addr146:
                  this._headlineTween = TweenMax.to(this.detailHeadlineLabel,SLIDE_ANIMATION_DURATION * 0.5,{"alpha":1});
                  if(_loc2_ || _loc1_)
                  {
                     addr165:
                     §§push(this._buttonGroupTween);
                     if(_loc2_ || _loc3_)
                     {
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                           }
                           addr201:
                           return;
                        }
                        §§goto(addr189);
                     }
                     §§goto(addr186);
                  }
                  §§goto(addr184);
               }
               addr138:
               this._headlineTween.kill();
               addr136:
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr146);
               }
               §§goto(addr186);
            }
            addr119:
            §§push(this._headlineTween);
            if(_loc2_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(!(_loc3_ && _loc1_))
                  {
                     §§goto(addr136);
                  }
               }
               §§goto(addr146);
            }
            §§goto(addr138);
         }
         this.buttonGroup.alpha = 0;
         if(!(_loc3_ && _loc3_))
         {
            this.scrollBar.value = 0;
            if(!_loc3_)
            {
               §§push(this._scrollGroupTween);
               if(!_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr165);
                  }
                  addr100:
                  this._scrollGroupTween = TweenMax.to(this.scrollGroup,SLIDE_ANIMATION_DURATION * 0.5,{"alpha":1});
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr119);
                  }
                  §§goto(addr138);
               }
               addr85:
               §§pop().kill();
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr100);
               }
               §§goto(addr138);
            }
            §§goto(addr186);
         }
         §§goto(addr85);
         §§push(this._scrollGroupTween);
      }
      
      private function handleRemoved() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            TweenMax.killDelayedCallsTo(this.changeSlide);
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr41);
         }
         this._tween = null;
         addr41:
      }
      
      private function overHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._mouseIsOver = true;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr47);
         }
         §§push(this._tween);
         if(_loc2_)
         {
            if(§§pop())
            {
               if(_loc2_)
               {
                  §§push(this._tween);
               }
            }
            §§goto(addr47);
         }
         §§pop().pause();
         addr47:
      }
      
      private function outHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._mouseIsOver = false;
            if(!_loc3_)
            {
               §§push(this._tween);
               if(!(_loc3_ && _loc3_))
               {
                  if(§§pop())
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               addr51:
               §§pop().resume();
            }
            return;
         }
         §§goto(addr51);
         §§push(this._tween);
      }
      
      private function onForumClicked(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            dispatchEvent(new Event(SHOW_FORUM));
         }
      }
      
      private function onLinkButtonClicked(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            dispatchEvent(new ItemClickEvent(OPEN_LINK,false,false,null,this.pagingList.selectedIndex));
         }
      }
      
      private function onRemoveHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._disposing = true;
            if(_loc3_ || _loc2_)
            {
               §§push(this._tween);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     §§goto(addr96);
                  }
                  §§goto(addr43);
               }
               §§pop().kill();
               if(_loc3_ || _loc3_)
               {
                  addr43:
                  §§push(this._slideTween);
                  if(_loc3_)
                  {
                     if(§§pop())
                     {
                        addr79:
                        if(!_loc2_)
                        {
                           §§push(this._slideTween);
                        }
                        §§push(this._scrollGroupTween);
                        if(_loc3_ || _loc3_)
                        {
                           if(§§pop())
                           {
                              if(_loc3_)
                              {
                                 addr91:
                                 §§push(this._scrollGroupTween);
                              }
                           }
                           §§goto(addr96);
                        }
                        §§pop().kill();
                        if(_loc3_)
                        {
                           §§goto(addr96);
                        }
                     }
                     addr55:
                     §§push(this._slideTweenOld);
                     if(_loc3_ || _loc2_)
                     {
                        if(§§pop())
                        {
                           addr132:
                           if(!_loc2_)
                           {
                              §§push(this._slideTweenOld);
                           }
                           this._buttonGroupTween.kill();
                           §§goto(addr96);
                        }
                        §§goto(addr79);
                     }
                     §§pop().kill();
                     if(_loc3_)
                     {
                        §§goto(addr79);
                     }
                     §§goto(addr91);
                  }
                  §§pop().kill();
                  if(_loc3_)
                  {
                     §§goto(addr55);
                  }
                  §§goto(addr96);
               }
               §§goto(addr132);
            }
         }
         §§push(this._buttonGroupTween);
         if(!_loc2_)
         {
            if(§§pop())
            {
               if(!_loc2_)
               {
                  §§goto(addr132);
               }
            }
            addr96:
            if(!_loc2_)
            {
               §§push(this._tween);
            }
            §§push(this._headlineTween);
            if(_loc3_)
            {
               if(§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(this._headlineTween);
                  }
               }
            }
            §§pop().kill();
            if(_loc3_ || Boolean(param1))
            {
            }
            return;
         }
         §§goto(addr132);
      }
      
      private function _NewsScreenPopup_Array1_c() : Array
      {
         return [this._NewsScreenPopup_Group1_c()];
      }
      
      private function _NewsScreenPopup_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            addr76:
            _loc1_.document = this;
            §§goto(addr79);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.mxmlContent = [this._NewsScreenPopup_VGroup1_c()];
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               addr79:
               return _loc1_;
            }
         }
         §§goto(addr76);
      }
      
      private function _NewsScreenPopup_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
            }
            _loc1_.gap = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._NewsScreenPopup_Group2_c(),this._NewsScreenPopup_Group3_c(),this._NewsScreenPopup_HGroup2_i()];
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr87);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr87:
         return _loc1_;
      }
      
      private function _NewsScreenPopup_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 724;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.height = 190;
               if(!_loc2_)
               {
                  _loc1_.clipAndEnableScrolling = true;
                  if(!_loc2_)
                  {
                     _loc1_.mxmlContent = [this._NewsScreenPopup_BriskMCDynaLib1_i(),this._NewsScreenPopup_BriskMCDynaLib2_i()];
                     if(_loc2_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr71);
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _NewsScreenPopup_BriskMCDynaLib1_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc3_)
         {
            _loc1_.addEventListener("click",this.__bigGfx_click);
            if(_loc2_ || _loc3_)
            {
               _loc1_.id = "bigGfx";
               if(_loc2_)
               {
               }
               §§goto(addr65);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr60);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr60:
            this.bigGfx = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr65);
         }
         addr65:
         BindingManager.executeBindings(this,"bigGfx",this.bigGfx);
         return _loc1_;
      }
      
      public function __bigGfx_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.onLinkButtonClicked(param1);
         }
      }
      
      private function _NewsScreenPopup_BriskMCDynaLib2_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.visible = false;
            if(_loc3_)
            {
               _loc1_.includeInLayout = false;
               if(_loc3_)
               {
               }
               §§goto(addr47);
            }
            _loc1_.id = "bigGfxOld";
            if(_loc3_)
            {
               addr47:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr80);
                  }
               }
               this.bigGfxOld = _loc1_;
               if(_loc2_)
               {
               }
            }
            §§goto(addr80);
         }
         BindingManager.executeBindings(this,"bigGfxOld",this.bigGfxOld);
         addr80:
         return _loc1_;
      }
      
      private function _NewsScreenPopup_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && _loc2_)
            {
            }
            addr79:
            _loc1_.document = this;
            §§goto(addr82);
         }
         _loc1_.height = 125;
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._NewsScreenPopup_Rect1_c(),this._NewsScreenPopup_Rect2_c(),this._NewsScreenPopup_VGroup2_c()];
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
            }
            addr82:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _NewsScreenPopup_Rect1_c() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.bottom = 7;
                  if(!_loc3_)
                  {
                     _loc1_.fill = this._NewsScreenPopup_SolidColor1_c();
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         _loc1_.initialized(this,null);
         addr73:
         return _loc1_;
      }
      
      private function _NewsScreenPopup_SolidColor1_c() : SolidColor
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SolidColor = new SolidColor();
         if(!_loc2_)
         {
            _loc1_.color = 16777215;
         }
         return _loc1_;
      }
      
      private function _NewsScreenPopup_Rect2_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.top = 2;
                  if(!_loc2_)
                  {
                     _loc1_.left = 2;
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.right = 2;
                        if(_loc3_)
                        {
                        }
                     }
                     addr84:
                     _loc1_.fill = this._NewsScreenPopup_LinearGradient1_c();
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr99);
            }
            §§goto(addr95);
         }
         _loc1_.bottom = 9;
         if(!_loc2_)
         {
            §§goto(addr84);
         }
         addr95:
         _loc1_.initialized(this,null);
         addr99:
         return _loc1_;
      }
      
      private function _NewsScreenPopup_LinearGradient1_c() : LinearGradient
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LinearGradient = new LinearGradient();
         if(!_loc2_)
         {
            _loc1_.rotation = 90;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.entries = [this._NewsScreenPopup_GradientEntry1_c(),this._NewsScreenPopup_GradientEntry2_c()];
            }
         }
         return _loc1_;
      }
      
      private function _NewsScreenPopup_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!_loc3_)
         {
            _loc1_.color = 16513776;
         }
         return _loc1_;
      }
      
      private function _NewsScreenPopup_GradientEntry2_c() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.color = 14999501;
         }
         return _loc1_;
      }
      
      private function _NewsScreenPopup_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._NewsScreenPopup_Group4_c(),this._NewsScreenPopup_Group5_c()];
                  if(_loc2_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr70);
         }
         _loc1_.document = this;
         addr70:
         return _loc1_;
      }
      
      private function _NewsScreenPopup_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.minHeight = 10;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._NewsScreenPopup_List1_i()];
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr61:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr61);
               }
            }
         }
         return _loc1_;
      }
      
      private function _NewsScreenPopup_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.itemRenderer = this._NewsScreenPopup_ClassFactory1_c();
            if(!_loc2_)
            {
               _loc1_.selectedIndex = 0;
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.height = 25;
                     if(!_loc2_)
                     {
                        _loc1_.setStyle("skinClass",BubblePagingListSkin);
                        if(_loc3_)
                        {
                           _loc1_.addEventListener("change",this.__pagingList_change);
                           if(_loc3_ || _loc2_)
                           {
                              _loc1_.id = "pagingList";
                              if(_loc3_)
                              {
                                 if(!_loc1_.document)
                                 {
                                    if(_loc2_)
                                    {
                                    }
                                 }
                              }
                           }
                        }
                     }
                     addr98:
                     this.pagingList = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  _loc1_.document = this;
                  if(!_loc2_)
                  {
                     §§goto(addr98);
                  }
               }
               §§goto(addr109);
            }
         }
         BindingManager.executeBindings(this,"pagingList",this.pagingList);
         addr109:
         return _loc1_;
      }
      
      private function _NewsScreenPopup_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_)
         {
            _loc1_.generator = BubblePagingItemRenderer;
         }
         return _loc1_;
      }
      
      public function __pagingList_change(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.handlePagingChanged(param1);
         }
      }
      
      private function _NewsScreenPopup_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._NewsScreenPopup_HGroup1_c(),this._NewsScreenPopup_VScrollBar1_i(),this._NewsScreenPopup_BriskImageDynaLib1_c()];
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr75:
               _loc1_.document = this;
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr75);
            }
         }
         addr78:
         return _loc1_;
      }
      
      private function _NewsScreenPopup_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._NewsScreenPopup_VGroup3_c()];
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr61);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr61);
            }
         }
         addr61:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _NewsScreenPopup_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.width = 605;
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.gap = 2;
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContent = [this._NewsScreenPopup_LocaLabel1_i(),this._NewsScreenPopup_Group6_c(),this._NewsScreenPopup_Group7_i()];
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     addr74:
                     _loc1_.document = this;
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        §§goto(addr74);
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _NewsScreenPopup_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.styleName = "blueThirteenCenter";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.maxWidth = 605;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.id = "detailHeadlineLabel";
                     if(!_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                              _loc1_.document = this;
                              if(_loc2_)
                              {
                              }
                           }
                        }
                     }
                  }
               }
               addr93:
               BindingManager.executeBindings(this,"detailHeadlineLabel",this.detailHeadlineLabel);
            }
            this.detailHeadlineLabel = _loc1_;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr93);
            }
         }
         return _loc1_;
      }
      
      private function _NewsScreenPopup_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr81);
         }
         _loc1_.height = 4;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._NewsScreenPopup_Line1_c(),this._NewsScreenPopup_Line2_c()];
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               addr78:
               _loc1_.document = this;
               §§goto(addr81);
            }
         }
         addr81:
         return _loc1_;
      }
      
      private function _NewsScreenPopup_Line1_c() : Line
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Line = new Line();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.xFrom = 0;
            if(!_loc2_)
            {
               _loc1_.yFrom = 1;
               if(_loc3_)
               {
               }
            }
            _loc1_.xTo = 600;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.yTo = 1;
               if(_loc3_)
               {
                  _loc1_.stroke = this._NewsScreenPopup_SolidColorStroke1_c();
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr74);
            }
         }
         _loc1_.initialized(this,null);
         addr74:
         return _loc1_;
      }
      
      private function _NewsScreenPopup_SolidColorStroke1_c() : SolidColorStroke
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SolidColorStroke = new SolidColorStroke();
         if(_loc3_)
         {
            _loc1_.color = 12171707;
         }
         return _loc1_;
      }
      
      private function _NewsScreenPopup_Line2_c() : Line
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Line = new Line();
         if(_loc2_)
         {
            _loc1_.xFrom = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.yFrom = 2;
               if(!_loc3_)
               {
                  _loc1_.xTo = 600;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr63);
               }
            }
            _loc1_.yTo = 2;
            if(_loc2_)
            {
               §§goto(addr63);
            }
         }
         _loc1_.initialized(this,null);
         addr63:
         _loc1_.stroke = this._NewsScreenPopup_SolidColorStroke2_c();
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _NewsScreenPopup_SolidColorStroke2_c() : SolidColorStroke
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SolidColorStroke = new SolidColorStroke();
         if(_loc3_)
         {
            _loc1_.color = 16711673;
         }
         return _loc1_;
      }
      
      private function _NewsScreenPopup_Group7_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.clipAndEnableScrolling = true;
            if(_loc3_)
            {
               _loc1_.maxHeight = 65;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.height = 65;
                  if(!_loc2_)
                  {
                     _loc1_.width = 605;
                     if(!_loc2_)
                     {
                        _loc1_.mxmlContent = [this._NewsScreenPopup_VGroup4_c()];
                        if(!_loc2_)
                        {
                           _loc1_.id = "scrollGroup";
                           if(_loc3_ || Boolean(_loc1_))
                           {
                           }
                        }
                        addr81:
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                     addr86:
                     this.scrollGroup = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  addr91:
                  BindingManager.executeBindings(this,"scrollGroup",this.scrollGroup);
               }
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr81);
                  }
                  §§goto(addr91);
               }
               §§goto(addr86);
            }
         }
         return _loc1_;
      }
      
      private function _NewsScreenPopup_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._NewsScreenPopup_LocaLabel2_i(),this._NewsScreenPopup_Group8_c()];
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr48);
         }
         _loc1_.document = this;
         addr48:
         return _loc1_;
      }
      
      private function _NewsScreenPopup_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "greyElevenCenter";
            if(_loc3_)
            {
               _loc1_.maxWidth = 605;
               if(!_loc2_)
               {
                  _loc1_.id = "detailFlavourLabel";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr64);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               addr64:
               _loc1_.document = this;
               if(_loc3_)
               {
                  addr69:
                  this.detailFlavourLabel = _loc1_;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr85);
               }
               BindingManager.executeBindings(this,"detailFlavourLabel",this.detailFlavourLabel);
               §§goto(addr85);
            }
            addr85:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _NewsScreenPopup_Group8_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.height = 10;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _NewsScreenPopup_VScrollBar1_i() : VScrollBar
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VScrollBar = new VScrollBar();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.right = 7;
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.styleName = "slimVScrollBar";
                  if(!_loc2_)
                  {
                     _loc1_.id = "scrollBar";
                     if(_loc3_)
                     {
                     }
                  }
                  addr79:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr84:
                     this.scrollBar = _loc1_;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr79);
                  }
               }
               §§goto(addr84);
            }
            §§goto(addr100);
         }
         BindingManager.executeBindings(this,"scrollBar",this.scrollBar);
         addr100:
         return _loc1_;
      }
      
      private function _NewsScreenPopup_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_newsScreenPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "shadow_bottom";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  addr68:
                  _loc1_.document = this;
               }
               _loc1_.bottom = 0;
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr68);
               }
            }
         }
         return _loc1_;
      }
      
      private function _NewsScreenPopup_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.gap = 55;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr81);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr81);
         }
         _loc1_.mxmlContent = [this._NewsScreenPopup_MultistateButton1_i(),this._NewsScreenPopup_MultistateButton2_i()];
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.id = "buttonGroup";
            if(!_loc2_)
            {
               §§goto(addr81);
            }
         }
         addr81:
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               _loc1_.document = this;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr124);
            }
            §§goto(addr118);
         }
         this.buttonGroup = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            addr118:
            BindingManager.executeBindings(this,"buttonGroup",this.buttonGroup);
            §§goto(addr124);
         }
         addr124:
         return _loc1_;
      }
      
      private function _NewsScreenPopup_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc2_)
         {
            _loc1_.width = 185;
            if(!_loc2_)
            {
               _loc1_.addEventListener("click",this.__buttonToForum_click);
               if(_loc3_)
               {
                  _loc1_.id = "buttonToForum";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
               }
            }
            this.buttonToForum = _loc1_;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               BindingManager.executeBindings(this,"buttonToForum",this.buttonToForum);
            }
         }
         return _loc1_;
      }
      
      public function __buttonToForum_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.onForumClicked(param1);
         }
      }
      
      private function _NewsScreenPopup_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || _loc3_)
         {
            _loc1_.width = 185;
            if(_loc2_)
            {
            }
            §§goto(addr90);
         }
         _loc1_.addEventListener("click",this.__buttonToLink_click);
         if(_loc2_)
         {
            _loc1_.id = "buttonToLink";
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.document = this;
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr90);
                  }
               }
            }
         }
         this.buttonToLink = _loc1_;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr90);
         }
         addr90:
         BindingManager.executeBindings(this,"buttonToLink",this.buttonToLink);
         return _loc1_;
      }
      
      public function __buttonToLink_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.onLinkButtonClicked(param1);
         }
      }
      
      public function ___NewsScreenPopup_PaperPopupWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      public function ___NewsScreenPopup_PaperPopupWindow1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.overHandler(param1);
         }
      }
      
      public function ___NewsScreenPopup_PaperPopupWindow1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.outHandler(param1);
         }
      }
      
      private function _NewsScreenPopup_bindingsSetup() : Array
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Array = [];
         if(_loc3_)
         {
            _loc1_[0] = new Binding(this,null,null,"scrollBar.viewport","scrollGroup");
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get bigGfx() : BriskMCDynaLib
      {
         return this._1389200807bigGfx;
      }
      
      public function set bigGfx(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1389200807bigGfx;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1389200807bigGfx = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bigGfx",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get bigGfxOld() : BriskMCDynaLib
      {
         return this._623702286bigGfxOld;
      }
      
      public function set bigGfxOld(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._623702286bigGfxOld;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._623702286bigGfxOld = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bigGfxOld",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buttonGroup() : HGroup
      {
         return this._1781625235buttonGroup;
      }
      
      public function set buttonGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1781625235buttonGroup;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1781625235buttonGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buttonGroup",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get buttonToForum() : MultistateButton
      {
         return this._78821332buttonToForum;
      }
      
      public function set buttonToForum(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._78821332buttonToForum;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._78821332buttonToForum = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buttonToForum",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buttonToLink() : MultistateButton
      {
         return this._972546791buttonToLink;
      }
      
      public function set buttonToLink(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._972546791buttonToLink;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._972546791buttonToLink = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buttonToLink",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get detailFlavourLabel() : LocaLabel
      {
         return this._223781260detailFlavourLabel;
      }
      
      public function set detailFlavourLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._223781260detailFlavourLabel;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._223781260detailFlavourLabel = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"detailFlavourLabel",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get detailHeadlineLabel() : LocaLabel
      {
         return this._1760597841detailHeadlineLabel;
      }
      
      public function set detailHeadlineLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1760597841detailHeadlineLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1760597841detailHeadlineLabel = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"detailHeadlineLabel",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get pagingList() : List
      {
         return this._1302042186pagingList;
      }
      
      public function set pagingList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1302042186pagingList;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1302042186pagingList = param1;
                  if(_loc3_)
                  {
                  }
                  addr42:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pagingList",_loc2_,param1));
               }
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr42);
            }
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollBar() : VScrollBar
      {
         return this._417762822scrollBar;
      }
      
      public function set scrollBar(param1:VScrollBar) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._417762822scrollBar;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._417762822scrollBar = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollBar",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollGroup() : Group
      {
         return this._2043238322scrollGroup;
      }
      
      public function set scrollGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2043238322scrollGroup;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._2043238322scrollGroup = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollGroup",_loc2_,param1));
         addr68:
      }
   }
}

