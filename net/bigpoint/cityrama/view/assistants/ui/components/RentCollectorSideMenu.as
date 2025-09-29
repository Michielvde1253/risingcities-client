package net.bigpoint.cityrama.view.assistants.ui.components
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.assistants.vo.RentCollectorSideMenuVo;
   import net.bigpoint.cityrama.model.detailViews.vo.ProgressBarMiniVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.VGroup;
   import spark.core.SpriteVisualElement;
   
   public class RentCollectorSideMenu extends Group
   {
      public static const SHOW_INFO:String = "SHOW_INFO";
      
      public static const SHOW_HIRE_INFO:String = "SHOW_HIRE_INFO";
      
      public static const HIDE_INFO:String = "HIDE_INFO";
      
      public static const USE_COLLECTOR:String = "USE_COLLECTOR";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         SHOW_INFO = "SHOW_INFO";
         if(_loc1_)
         {
            SHOW_HIRE_INFO = "SHOW_HIRE_INFO";
            if(!_loc2_)
            {
               HIDE_INFO = "HIDE_INFO";
               if(!_loc2_)
               {
                  USE_COLLECTOR = "USE_COLLECTOR";
                  if(_loc2_ && RentCollectorSideMenu)
                  {
                  }
               }
            }
         }
         §§goto(addr50);
      }
      
      public static const PLUS_CLICKED:String = "PLUS_CLICKED";
      
      addr50:
      
      private var _738471190iconBase:BriskImageDynaLib;
      
      private var _1412649594iconGroup:Group;
      
      private var _1784090142menuContainer:Group;
      
      private var _398457948miniProgress:ProgressBarMini;
      
      private var _1849499341plusIcon:BriskImageDynaLib;
      
      private var _402978835rentCollectorIcon:BriskImageDynaLib;
      
      private var _1397564793rentCollectorSparkleSprite:SpriteVisualElement;
      
      private var _1935734112saleIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:RentCollectorSideMenuVo;
      
      private var _isDirty:Boolean;
      
      private var _saleTimer:Timer;
      
      private var _salePulseOver:Boolean;
      
      private var _pulsatingDone:Boolean;
      
      public function RentCollectorSideMenu()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(_loc1_ || _loc2_)
            {
            }
            §§goto(addr62);
         }
         mx_internal::_document = this;
         if(!(_loc2_ && _loc2_))
         {
            this.minWidth = 55;
            if(!_loc2_)
            {
               §§goto(addr62);
            }
            addr62:
            this.minHeight = 53;
            if(!(_loc2_ && Boolean(this)))
            {
               addr72:
               this.mxmlContent = [this._RentCollectorSideMenu_VGroup1_c(),this._RentCollectorSideMenu_Group3_i()];
            }
            return;
         }
         §§goto(addr72);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr53);
         }
         this.__moduleFactoryInitialized = true;
         addr53:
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
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:ProgressBarMiniVo = null;
         if(!_loc4_)
         {
            super.commitProperties();
            if(_loc3_ || _loc2_)
            {
               §§push(this._isDirty);
               if(_loc3_)
               {
                  §§push(§§pop());
                  if(_loc3_ || Boolean(this))
                  {
                     if(§§pop())
                     {
                        if(!(_loc4_ && _loc2_))
                        {
                           §§pop();
                           addr293:
                           if(_loc3_ || Boolean(_loc1_))
                           {
                              §§push(this._data);
                              if(_loc3_ || _loc3_)
                              {
                                 §§push(§§pop());
                                 if(_loc3_)
                                 {
                                 }
                              }
                              addr129:
                              §§push(§§pop().rentCollectorRunning);
                           }
                           §§push(this._data);
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(§§pop().saleActive);
                              if(_loc3_)
                              {
                                 §§push(§§pop());
                                 if(!(_loc4_ && _loc3_))
                                 {
                                    §§push(§§pop());
                                    if(_loc3_)
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc3_)
                                          {
                                          }
                                          addr426:
                                          if(!§§pop())
                                          {
                                             if(_loc3_ || _loc2_)
                                             {
                                                addr434:
                                                if(this._saleTimer)
                                                {
                                                   if(_loc4_)
                                                   {
                                                   }
                                                }
                                             }
                                             addr439:
                                             this.handleSaleTimerComplete();
                                          }
                                          §§goto(addr441);
                                       }
                                       addr337:
                                       §§push(§§pop());
                                    }
                                    if(§§pop())
                                    {
                                       if(!_loc4_)
                                       {
                                          §§pop();
                                          if(_loc3_)
                                          {
                                             addr344:
                                             §§push(this._pulsatingDone);
                                             if(_loc4_ && Boolean(_loc1_))
                                             {
                                             }
                                          }
                                          addr441:
                                          return;
                                       }
                                       §§goto(addr426);
                                    }
                                    addr356:
                                    if(§§pop())
                                    {
                                       if(!(_loc4_ && Boolean(_loc1_)))
                                       {
                                          this._saleTimer = new Timer(500,120);
                                          if(!(_loc4_ && Boolean(this)))
                                          {
                                             this._saleTimer.addEventListener(TimerEvent.TIMER,this.handleSaleTimer);
                                             if(_loc3_)
                                             {
                                             }
                                             addr400:
                                             this._saleTimer.start();
                                             if(!_loc4_)
                                             {
                                                addr405:
                                                this._pulsatingDone = true;
                                                if(!(_loc3_ || Boolean(this)))
                                                {
                                                   §§goto(addr439);
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr434);
                                             }
                                          }
                                          addr422:
                                       }
                                       addr386:
                                       this._saleTimer.addEventListener(TimerEvent.TIMER_COMPLETE,this.handleSaleTimerComplete);
                                       if(!(_loc4_ && _loc2_))
                                       {
                                          §§goto(addr400);
                                       }
                                       §§goto(addr405);
                                    }
                                    else
                                    {
                                       §§push(this._data);
                                    }
                                    §§goto(addr426);
                                 }
                                 §§push(!§§pop());
                                 if(_loc3_)
                                 {
                                    §§goto(addr356);
                                 }
                                 §§goto(addr426);
                              }
                              §§pop();
                              if(_loc3_ || Boolean(this))
                              {
                                 §§push(!this._saleTimer);
                                 if(!(_loc4_ && _loc3_))
                                 {
                                    §§goto(addr337);
                                 }
                                 §§goto(addr356);
                              }
                              §§goto(addr386);
                           }
                           §§goto(addr426);
                           §§push(§§pop().saleActive);
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(!(_loc4_ && Boolean(_loc1_)))
                     {
                        this._isDirty = false;
                        if(_loc4_)
                        {
                        }
                        addr271:
                        var _loc2_:*;
                        this.miniProgress.visible = _loc2_ = false;
                        this.miniProgress.includeInLayout = _loc2_;
                        if(_loc3_ || _loc2_)
                        {
                           addr291:
                           this.iconBase.filters = [];
                        }
                        §§goto(addr293);
                     }
                     this.rentCollectorIcon.briskDynaVo = this._data.iconVo;
                     if(_loc3_)
                     {
                     }
                     addr133:
                     §§push(this.iconBase);
                     if(_loc3_ || _loc3_)
                     {
                        §§pop().briskDynaVo = new BriskDynaVo("gui_ui_questSide","questmarker_base_noShadow");
                        if(_loc3_)
                        {
                        }
                     }
                     else
                     {
                        §§goto(addr291);
                     }
                     §§goto(addr293);
                  }
                  §§goto(addr426);
               }
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     §§goto(addr133);
                  }
               }
               else
               {
                  §§push(this.iconBase);
                  if(_loc3_ || _loc2_)
                  {
                     §§pop().briskDynaVo = new BriskDynaVo("gui_ui_questSide","questmarker_base");
                     if(!_loc4_)
                     {
                        §§goto(addr271);
                     }
                     §§goto(addr291);
                  }
               }
               §§goto(addr291);
            }
            §§push(this.plusIcon);
            §§push(this.plusIcon);
            §§push(this._data.saleActive);
            if(_loc3_)
            {
               §§push(!§§pop());
            }
            §§pop().includeInLayout = §§pop().visible = §§pop();
            if(!_loc4_)
            {
               this.saleIcon.visible = _loc2_ = this._data.saleActive;
               this.saleIcon.includeInLayout = _loc2_;
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr129);
                  §§push(this._data);
               }
               §§goto(addr133);
            }
            §§goto(addr271);
         }
         _loc1_ = new ProgressBarMiniVo();
         if(!(_loc4_ && _loc2_))
         {
            _loc1_.currentTime = this._data.timerVo.currentTime;
            if(!_loc4_)
            {
               _loc1_.endTime = this._data.timerVo.targetTime;
               if(!(_loc4_ && _loc3_))
               {
                  _loc1_.startTime = this._data.timerVo.startTime;
                  if(_loc3_)
                  {
                     §§push(this.miniProgress);
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        §§pop().data = _loc1_;
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§push(this.miniProgress);
                        }
                        §§goto(addr434);
                     }
                     this.miniProgress.visible = _loc2_ = true;
                     §§pop().includeInLayout = _loc2_;
                     if(_loc3_)
                     {
                        TweenMax.to(this.iconBase,0,{"glowFilter":{
                           "color":15844410,
                           "alpha":1,
                           "blurX":20,
                           "blurY":20,
                           "strength":2,
                           "quality":1
                        }});
                        if(_loc4_ && Boolean(_loc1_))
                        {
                        }
                     }
                     §§goto(addr386);
                  }
                  §§goto(addr405);
               }
               §§goto(addr344);
            }
            §§goto(addr422);
         }
         §§goto(addr293);
      }
      
      private function handleSaleTimerComplete(param1:TimerEvent = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(this._saleTimer)
            {
               if(_loc2_ || Boolean(this))
               {
                  this._saleTimer.removeEventListener(TimerEvent.TIMER,this.handleSaleTimer);
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr65);
         }
         this._saleTimer.removeEventListener(TimerEvent.TIMER_COMPLETE,this.handleSaleTimerComplete);
         if(!_loc3_)
         {
            this._saleTimer = null;
         }
         addr65:
      }
      
      private function handleSaleTimer(param1:TimerEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            if(this._salePulseOver)
            {
               if(_loc3_)
               {
                  §§push(this.saleIcon);
                  if(!_loc2_)
                  {
                     §§push("salebadge_mini_normal");
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§pop().dynaBmpSourceName = §§pop();
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                     §§goto(addr75);
                  }
                  addr69:
                  §§pop().dynaBmpSourceName = §§pop();
                  if(_loc2_)
                  {
                  }
                  §§goto(addr75);
               }
               this._salePulseOver = true;
               §§goto(addr75);
            }
            else
            {
               §§push(this.saleIcon);
            }
            §§goto(addr69);
            §§push("salebadge_mini_over");
         }
         this._salePulseOver = false;
         if(_loc2_)
         {
         }
         addr75:
      }
      
      private function onIconOver() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(this._data.rentCollectorRunning)
            {
               if(!_loc2_)
               {
                  this.rentCollectorIcon.briskDynaVo = this._data.overIconVo;
                  if(_loc1_ || _loc2_)
                  {
                     dispatchEvent(new Event(SHOW_INFO,true,true));
                  }
               }
            }
         }
      }
      
      private function onIconOut() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this._data.rentCollectorRunning)
            {
               if(_loc1_ || _loc2_)
               {
               }
            }
            §§goto(addr46);
         }
         this.rentCollectorIcon.briskDynaVo = this._data.iconVo;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr46);
         }
         addr46:
         dispatchEvent(new Event(HIDE_INFO,true,true));
      }
      
      private function onIconClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            if(this._data.rentCollectorRunning)
            {
               if(_loc1_)
               {
                  dispatchEvent(new Event(USE_COLLECTOR,true,true));
               }
            }
         }
      }
      
      private function onPlusMouseOver() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.plusIcon);
            if(_loc1_)
            {
               if(§§pop().includeInLayout)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(this.plusIcon);
                     if(_loc2_)
                     {
                     }
                     addr56:
                     §§pop().scaleY = this.plusIcon.scaleY + 0.05;
                     §§goto(addr157);
                  }
                  addr150:
                  dispatchEvent(new Event(SHOW_HIRE_INFO,true,true));
                  §§goto(addr157);
               }
               else
               {
                  §§push(this.saleIcon);
                  if(!_loc2_)
                  {
                     if(§§pop().includeInLayout)
                     {
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§push(Boolean(this._saleTimer));
                           if(_loc1_)
                           {
                              if(§§pop())
                              {
                                 if(_loc2_ && Boolean(this))
                                 {
                                 }
                              }
                              addr109:
                              if(§§pop())
                              {
                                 if(_loc1_ || Boolean(this))
                                 {
                                 }
                                 §§goto(addr157);
                              }
                              §§goto(addr144);
                           }
                           §§pop();
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§goto(addr109);
                              §§push(this._saleTimer.running);
                           }
                        }
                        this._saleTimer.stop();
                        if(!(_loc2_ && _loc2_))
                        {
                           §§goto(addr134);
                        }
                        §§goto(addr157);
                     }
                     §§goto(addr150);
                  }
               }
               §§pop().dynaBmpSourceName = "salebadge_mini_over";
               if(_loc1_)
               {
                  §§goto(addr150);
               }
               addr157:
               if(_loc2_)
               {
                  addr134:
                  this._salePulseOver = true;
                  if(_loc1_ || _loc1_)
                  {
                     addr144:
                     §§push(this.saleIcon);
                  }
               }
               return;
            }
            §§push(this.plusIcon);
            if(_loc1_ || _loc2_)
            {
               §§pop().scaleX = §§pop().scaleX + 0.05;
               if(_loc1_ || _loc1_)
               {
               }
               §§goto(addr134);
            }
         }
         §§goto(addr56);
         §§push(this.plusIcon);
      }
      
      private function onPlusMouseOut() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.plusIcon);
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop().includeInLayout)
               {
                  if(_loc1_)
                  {
                     §§push(this.plusIcon);
                     if(_loc1_)
                     {
                     }
                     addr51:
                     §§pop().scaleY = 1;
                     §§goto(addr147);
                  }
               }
               else
               {
                  §§push(this.saleIcon);
                  if(!_loc2_)
                  {
                     if(§§pop().includeInLayout)
                     {
                        if(_loc1_ || _loc2_)
                        {
                           §§push(Boolean(this._saleTimer));
                           if(_loc1_ || _loc2_)
                           {
                              if(§§pop())
                              {
                                 if(_loc1_ || _loc1_)
                                 {
                                 }
                              }
                              addr104:
                              if(§§pop())
                              {
                                 if(!_loc2_)
                                 {
                                    this._saleTimer.start();
                                    if(_loc1_ || Boolean(this))
                                    {
                                    }
                                 }
                                 §§goto(addr147);
                              }
                              §§goto(addr129);
                           }
                           §§pop();
                           if(!_loc2_)
                           {
                              §§goto(addr104);
                              §§push(this._saleTimer.currentCount < this._saleTimer.repeatCount);
                           }
                        }
                        this._salePulseOver = false;
                        if(!_loc2_)
                        {
                           §§goto(addr129);
                        }
                        §§goto(addr147);
                     }
                  }
               }
               §§pop().dynaBmpSourceName = "salebadge_mini_normal";
               if(_loc1_ || Boolean(this))
               {
               }
               §§goto(addr147);
            }
            §§push(1);
            if(_loc1_ || Boolean(this))
            {
               §§pop().scaleX = §§pop();
               if(_loc1_ || _loc2_)
               {
                  addr147:
                  if(!_loc1_)
                  {
                     addr129:
                     §§push(this.saleIcon);
                  }
                  else
                  {
                     addr54:
                  }
                  return;
                  §§push(this.plusIcon);
               }
               §§goto(addr54);
            }
            §§goto(addr51);
         }
         dispatchEvent(new Event(HIDE_INFO,true,true));
         §§goto(addr51);
      }
      
      private function onPlusClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(Boolean(this._saleTimer));
            if(_loc2_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                     §§pop();
                     §§goto(addr93);
                  }
               }
            }
            if(§§pop())
            {
               if(!(_loc1_ && _loc1_))
               {
                  this._saleTimer.stop();
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr93);
               }
            }
            §§goto(addr86);
         }
         this.handleSaleTimerComplete();
         if(!(_loc1_ && Boolean(this)))
         {
            addr86:
            dispatchEvent(new Event(PLUS_CLICKED,true,true));
            §§goto(addr93);
         }
         addr93:
         if(_loc2_)
         {
            §§push(this._saleTimer.currentCount < this._saleTimer.repeatCount);
         }
      }
      
      public function set data(param1:RentCollectorSideMenuVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_)
               {
                  this._data = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               addr62:
               invalidateProperties();
            }
            §§goto(addr64);
         }
         this._isDirty = true;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr62);
         }
         addr64:
      }
      
      override public function get measuredHeight() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            if(this.miniProgress.includeInLayout)
            {
               if(_loc2_)
               {
                  return this.minHeight + this.miniProgress.height - 3;
               }
            }
         }
         return this.minHeight;
      }
      
      override public function get measuredWidth() : Number
      {
         return this.minWidth;
      }
      
      private function _RentCollectorSideMenu_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.verticalAlign = "top";
            if(_loc3_)
            {
            }
            addr82:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr87:
                  _loc1_.document = this;
               }
            }
            §§goto(addr90);
         }
         _loc1_.horizontalAlign = "center";
         if(!_loc3_)
         {
            _loc1_.gap = -3;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.maxWidth = 55;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.width = 55;
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContent = [this._RentCollectorSideMenu_Group2_i(),this._RentCollectorSideMenu_ProgressBarMini1_i()];
                     if(_loc2_)
                     {
                     }
                  }
                  addr90:
                  return _loc1_;
               }
            }
            §§goto(addr87);
         }
         §§goto(addr82);
      }
      
      private function _RentCollectorSideMenu_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mouseEnabledWhereTransparent = false;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._RentCollectorSideMenu_BriskImageDynaLib1_i(),this._RentCollectorSideMenu_BriskImageDynaLib2_i(),this._RentCollectorSideMenu_BriskImageDynaLib3_i(),this._RentCollectorSideMenu_BriskImageDynaLib4_i(),this._RentCollectorSideMenu_SpriteVisualElement1_i()];
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.id = "iconGroup";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                           §§goto(addr89);
                        }
                     }
                  }
               }
               §§goto(addr83);
            }
         }
         this.iconGroup = _loc1_;
         if(!_loc3_)
         {
            addr83:
            BindingManager.executeBindings(this,"iconGroup",this.iconGroup);
            §§goto(addr89);
         }
         addr89:
         return _loc1_;
      }
      
      private function _RentCollectorSideMenu_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "questmarker_base";
            if(_loc3_)
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.addEventListener("rollOver",this.__iconBase_rollOver);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           _loc1_.addEventListener("rollOut",this.__iconBase_rollOut);
                           if(!(_loc2_ && _loc3_))
                           {
                              _loc1_.addEventListener("click",this.__iconBase_click);
                              if(_loc3_ || _loc3_)
                              {
                              }
                              §§goto(addr136);
                           }
                        }
                        addr120:
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr136);
                     }
                  }
                  _loc1_.id = "iconBase";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr130);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr120);
                  }
               }
            }
         }
         this.iconBase = _loc1_;
         if(_loc3_)
         {
            addr130:
            BindingManager.executeBindings(this,"iconBase",this.iconBase);
            §§goto(addr136);
         }
         addr136:
         return _loc1_;
      }
      
      public function __iconBase_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.onIconOver();
         }
      }
      
      public function __iconBase_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.onIconOut();
         }
      }
      
      public function __iconBase_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.onIconClick();
         }
      }
      
      private function _RentCollectorSideMenu_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_rentCollector";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "collector_inactive_icon";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.width = 55;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr140);
               }
               addr97:
               _loc1_.id = "rentCollectorIcon";
               if(_loc2_)
               {
                  addr102:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                        addr119:
                        _loc1_.document = this;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        addr134:
                        BindingManager.executeBindings(this,"rentCollectorIcon",this.rentCollectorIcon);
                     }
                     §§goto(addr140);
                  }
               }
            }
            _loc1_.height = 48;
            if(_loc2_)
            {
               _loc1_.top = 2;
               if(!_loc3_)
               {
                  _loc1_.left = 6;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.addEventListener("rollOver",this.__rentCollectorIcon_rollOver);
                     if(_loc2_)
                     {
                        _loc1_.addEventListener("rollOut",this.__rentCollectorIcon_rollOut);
                        if(_loc2_)
                        {
                        }
                        §§goto(addr97);
                     }
                     _loc1_.addEventListener("click",this.__rentCollectorIcon_click);
                     if(_loc2_ || Boolean(this))
                     {
                        §§goto(addr97);
                     }
                     §§goto(addr102);
                  }
               }
               §§goto(addr134);
            }
            §§goto(addr119);
         }
         this.rentCollectorIcon = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr119);
         }
         addr140:
         return _loc1_;
      }
      
      public function __rentCollectorIcon_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.onIconOver();
         }
      }
      
      public function __rentCollectorIcon_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.onIconOut();
         }
      }
      
      public function __rentCollectorIcon_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.onIconClick();
         }
      }
      
      private function _RentCollectorSideMenu_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_mainbar_icon_add";
               if(!_loc2_)
               {
                  _loc1_.top = 0;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr65);
               }
               addr50:
               _loc1_.includeInLayout = false;
               if(_loc3_)
               {
                  _loc1_.visible = false;
                  if(_loc3_ || Boolean(this))
                  {
                     addr65:
                     _loc1_.addEventListener("click",this.__plusIcon_click);
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.addEventListener("rollOver",this.__plusIcon_rollOver);
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           _loc1_.addEventListener("rollOut",this.__plusIcon_rollOut);
                           if(_loc3_ || Boolean(_loc1_))
                           {
                              addr108:
                              _loc1_.id = "plusIcon";
                              if(_loc3_ || Boolean(_loc1_))
                              {
                                 addr118:
                                 if(!_loc1_.document)
                                 {
                                    if(_loc3_ || Boolean(_loc1_))
                                    {
                                    }
                                 }
                              }
                           }
                        }
                        _loc1_.document = this;
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                     §§goto(addr155);
                  }
                  §§goto(addr108);
               }
               §§goto(addr118);
            }
            this.plusIcon = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
               addr155:
               BindingManager.executeBindings(this,"plusIcon",this.plusIcon);
               return _loc1_;
            }
            §§goto(addr65);
         }
         _loc1_.right = 3;
         if(_loc3_)
         {
            §§goto(addr50);
         }
         §§goto(addr65);
      }
      
      public function __plusIcon_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.onPlusClick();
         }
      }
      
      public function __plusIcon_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.onPlusMouseOver();
         }
      }
      
      public function __plusIcon_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.onPlusMouseOut();
         }
      }
      
      private function _RentCollectorSideMenu_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_rentCollector";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "salebadge_mini_normal";
               if(_loc2_)
               {
                  _loc1_.top = 0;
                  if(_loc2_)
                  {
                     _loc1_.right = 3;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.includeInLayout = false;
                        if(_loc2_ || _loc2_)
                        {
                        }
                        §§goto(addr134);
                     }
                     addr71:
                     _loc1_.addEventListener("click",this.__saleIcon_click);
                     if(_loc2_)
                     {
                        _loc1_.addEventListener("rollOver",this.__saleIcon_rollOver);
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           addr90:
                           _loc1_.addEventListener("rollOut",this.__saleIcon_rollOut);
                           if(_loc2_ || Boolean(_loc1_))
                           {
                              _loc1_.id = "saleIcon";
                              if(!(_loc3_ && Boolean(_loc1_)))
                              {
                                 if(!_loc1_.document)
                                 {
                                    if(_loc3_)
                                    {
                                    }
                                 }
                              }
                              §§goto(addr134);
                           }
                        }
                     }
                  }
                  _loc1_.visible = false;
                  if(_loc2_)
                  {
                     §§goto(addr71);
                  }
                  §§goto(addr90);
               }
               §§goto(addr129);
            }
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr129:
            this.saleIcon = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr134);
         }
         addr134:
         BindingManager.executeBindings(this,"saleIcon",this.saleIcon);
         return _loc1_;
      }
      
      public function __saleIcon_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.onPlusClick();
         }
      }
      
      public function __saleIcon_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.onPlusMouseOver();
         }
      }
      
      public function __saleIcon_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.onPlusMouseOut();
         }
      }
      
      private function _RentCollectorSideMenu_SpriteVisualElement1_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_)
         {
            _loc1_.mouseChildren = false;
            if(_loc2_ || _loc3_)
            {
               _loc1_.mouseEnabled = false;
               if(_loc2_)
               {
               }
            }
            addr63:
            _loc1_.initialized(this,"rentCollectorSparkleSprite");
            if(!_loc3_)
            {
               addr69:
               this.rentCollectorSparkleSprite = _loc1_;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr85);
            }
            BindingManager.executeBindings(this,"rentCollectorSparkleSprite",this.rentCollectorSparkleSprite);
            addr85:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _RentCollectorSideMenu_ProgressBarMini1_i() : ProgressBarMini
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ProgressBarMini = new ProgressBarMini();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.width = 40;
            if(_loc3_ || _loc3_)
            {
               _loc1_.revertProgress = true;
               if(_loc3_)
               {
               }
               §§goto(addr85);
            }
            _loc1_.id = "miniProgress";
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            §§goto(addr79);
         }
         addr74:
         this.miniProgress = _loc1_;
         if(_loc3_)
         {
            addr79:
            BindingManager.executeBindings(this,"miniProgress",this.miniProgress);
         }
         addr85:
         return _loc1_;
      }
      
      private function _RentCollectorSideMenu_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.left = -250;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.top = -5;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.id = "menuContainer";
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr67:
                  _loc1_.document = this;
                  if(!(_loc2_ && _loc2_))
                  {
                     addr84:
                     this.menuContainer = _loc1_;
                     if(_loc3_ || _loc3_)
                     {
                        BindingManager.executeBindings(this,"menuContainer",this.menuContainer);
                     }
                  }
               }
               §§goto(addr100);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr67);
            }
            addr100:
            return _loc1_;
         }
         §§goto(addr84);
      }
      
      [Bindable(event="propertyChange")]
      public function get iconBase() : BriskImageDynaLib
      {
         return this._738471190iconBase;
      }
      
      public function set iconBase(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._738471190iconBase;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._738471190iconBase = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconBase",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get iconGroup() : Group
      {
         return this._1412649594iconGroup;
      }
      
      public function set iconGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1412649594iconGroup;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1412649594iconGroup = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconGroup",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get menuContainer() : Group
      {
         return this._1784090142menuContainer;
      }
      
      public function set menuContainer(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1784090142menuContainer;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1784090142menuContainer = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               addr70:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"menuContainer",_loc2_,param1));
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr70);
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get miniProgress() : ProgressBarMini
      {
         return this._398457948miniProgress;
      }
      
      public function set miniProgress(param1:ProgressBarMini) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._398457948miniProgress;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._398457948miniProgress = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr70:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"miniProgress",_loc2_,param1));
               }
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr70);
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get plusIcon() : BriskImageDynaLib
      {
         return this._1849499341plusIcon;
      }
      
      public function set plusIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1849499341plusIcon;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1849499341plusIcon = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"plusIcon",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get rentCollectorIcon() : BriskImageDynaLib
      {
         return this._402978835rentCollectorIcon;
      }
      
      public function set rentCollectorIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._402978835rentCollectorIcon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._402978835rentCollectorIcon = param1;
                  if(_loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rentCollectorIcon",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get rentCollectorSparkleSprite() : SpriteVisualElement
      {
         return this._1397564793rentCollectorSparkleSprite;
      }
      
      public function set rentCollectorSparkleSprite(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1397564793rentCollectorSparkleSprite;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1397564793rentCollectorSparkleSprite = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rentCollectorSparkleSprite",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get saleIcon() : BriskImageDynaLib
      {
         return this._1935734112saleIcon;
      }
      
      public function set saleIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1935734112saleIcon;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1935734112saleIcon = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"saleIcon",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
   }
}

