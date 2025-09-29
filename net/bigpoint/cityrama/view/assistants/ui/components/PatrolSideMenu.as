package net.bigpoint.cityrama.view.assistants.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.assistants.vo.PatrolViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.ProgressBarMiniVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.VGroup;
   
   public class PatrolSideMenu extends Group
   {
      public static const SHOW_INFO:String = "SHOW_INFO";
      
      public static const HIDE_INFO:String = "HIDE_INFO";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         SHOW_INFO = "SHOW_INFO";
         if(!_loc1_)
         {
            HIDE_INFO = "HIDE_INFO";
            if(_loc1_)
            {
            }
            §§goto(addr29);
         }
      }
      
      public static const CLICK_INFO:String = "CLICK_INFO";
      
      addr29:
      
      private var _2131590956itemGroup:Group;
      
      private var _1784090142menuContainer:Group;
      
      private var _398457948miniProgress:ProgressBarMini;
      
      private var _1914490085patrolIcon:BriskImageDynaLib;
      
      private var _1849499341plusIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:PatrolViewVo;
      
      private var _isDirty:Boolean;
      
      public function PatrolSideMenu()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_ && _loc1_)
               {
               }
               §§goto(addr74);
            }
            §§goto(addr57);
         }
         this.minWidth = 55;
         if(!_loc2_)
         {
            addr57:
            this.minHeight = 53;
            if(_loc1_ || _loc2_)
            {
               this.mxmlContent = [this._PatrolSideMenu_VGroup1_c(),this._PatrolSideMenu_Group3_i()];
            }
            §§goto(addr74);
         }
         addr74:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                     return;
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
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
            if(_loc3_)
            {
               §§push(this._isDirty);
               if(!_loc4_)
               {
                  §§push(§§pop());
                  if(!_loc4_)
                  {
                     if(§§pop())
                     {
                        if(_loc4_ && _loc2_)
                        {
                        }
                     }
                     §§goto(addr53);
                  }
                  §§pop();
                  if(_loc3_)
                  {
                     §§push(this._data);
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(§§pop());
                        if(_loc3_)
                        {
                           §§goto(addr53);
                        }
                     }
                     addr73:
                     §§push(§§pop().isActive);
                  }
                  §§goto(addr281);
               }
               if(§§pop())
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(this.plusIcon);
                     if(_loc3_)
                     {
                        §§push(this.plusIcon);
                        if(_loc3_ || _loc3_)
                        {
                           §§push(false);
                           if(!(_loc4_ && _loc3_))
                           {
                              addr275:
                              §§push(§§pop());
                              if(!(_loc4_ && _loc2_))
                              {
                                 var _loc2_:* = §§pop();
                                 if(!(_loc4_ && _loc2_))
                                 {
                                    §§pop().visible = §§pop();
                                    if(!_loc4_)
                                    {
                                       §§push(_loc2_);
                                       if(!(_loc4_ && Boolean(_loc1_)))
                                       {
                                          if(!_loc4_)
                                          {
                                             §§pop().includeInLayout = §§pop();
                                             if(_loc3_)
                                             {
                                             }
                                          }
                                       }
                                       addr278:
                                       §§pop().includeInLayout = §§pop();
                                       if(_loc3_)
                                       {
                                          §§goto(addr281);
                                       }
                                    }
                                    addr277:
                                    §§goto(addr278);
                                 }
                                 addr276:
                                 §§goto(addr277);
                                 §§push(_loc2_);
                              }
                              §§pop().visible = §§pop();
                              §§goto(addr276);
                           }
                           addr274:
                           _loc2_ = §§pop();
                           §§goto(addr275);
                        }
                        addr273:
                        §§goto(addr274);
                        §§push(§§pop());
                     }
                     else
                     {
                        addr270:
                        §§push(this.plusIcon);
                     }
                     §§goto(addr273);
                     §§push(true);
                  }
                  _loc1_ = new ProgressBarMiniVo();
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.currentTime = this._data.timerVo.currentTime;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.endTime = this._data.timerVo.targetTime;
                        if(_loc3_)
                        {
                        }
                        addr209:
                        §§push(this.patrolIcon);
                        if(!_loc4_)
                        {
                           addr233:
                           §§push("gui_main_hud");
                           if(_loc3_)
                           {
                              §§pop().dynaLibName = §§pop();
                              addr234:
                              if(!_loc4_)
                              {
                                 addr219:
                                 §§push(this.patrolIcon);
                              }
                           }
                           §§pop().dynaBmpSourceName = §§pop();
                           §§goto(addr234);
                        }
                        §§push("patrolIcon_");
                        if(!(_loc4_ && Boolean(_loc1_)))
                        {
                           §§push(§§pop() + this._data.gfxId);
                        }
                        §§goto(addr233);
                     }
                     addr183:
                     §§push(this.miniProgress);
                     if(_loc3_ || _loc3_)
                     {
                        §§pop().data = _loc1_;
                        if(!_loc4_)
                        {
                           §§push(this.miniProgress);
                        }
                        §§goto(addr234);
                     }
                     §§pop().includeInLayout = this.miniProgress.visible = true;
                     if(!_loc4_)
                     {
                        §§goto(addr209);
                     }
                     §§goto(addr219);
                  }
                  _loc1_.startTime = this._data.timerVo.startTime;
                  if(!_loc4_)
                  {
                     §§goto(addr183);
                  }
                  §§goto(addr219);
               }
               else
               {
                  §§push(this.patrolIcon);
                  if(!_loc4_)
                  {
                     addr253:
                     §§push("gui_main_hud");
                     if(_loc3_ || _loc3_)
                     {
                        §§pop().dynaLibName = §§pop();
                        if(_loc3_)
                        {
                           §§push(this.patrolIcon);
                        }
                     }
                     §§pop().dynaBmpSourceName = §§pop();
                     if(_loc4_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr253);
                  §§push("patrolIcon_0");
               }
               §§goto(addr53);
            }
            this._isDirty = false;
            if(_loc3_ || _loc2_)
            {
               §§goto(addr73);
               §§push(this._data);
            }
            addr53:
            if(§§pop())
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr281:
               this.miniProgress.includeInLayout = this.miniProgress.visible = false;
            }
            return;
         }
         §§goto(addr270);
         §§push(this.plusIcon);
      }
      
      private function onClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            dispatchEvent(new Event(CLICK_INFO,true,true));
         }
      }
      
      private function onMouseOver() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.plusIcon);
            if(!_loc2_)
            {
               if(§§pop().includeInLayout)
               {
                  if(!_loc2_)
                  {
                     §§push(this.plusIcon);
                     if(_loc1_ || _loc1_)
                     {
                     }
                     addr70:
                     §§pop().scaleY = this.plusIcon.scaleY + 0.05;
                     §§goto(addr68);
                  }
               }
            }
            §§push(this.plusIcon);
            if(_loc1_ || _loc1_)
            {
               §§pop().scaleX = §§pop().scaleX + 0.05;
               if(!(_loc2_ && _loc1_))
               {
                  addr68:
                  if(_loc1_ || _loc1_)
                  {
                  }
                  return;
                  §§push(this.plusIcon);
               }
               §§goto(addr68);
            }
            §§goto(addr70);
         }
         dispatchEvent(new Event(SHOW_INFO,true,true));
         §§goto(addr70);
      }
      
      private function onMouseOut() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            §§push(this.plusIcon);
            if(!(_loc1_ && _loc2_))
            {
               if(§§pop().includeInLayout)
               {
                  if(_loc1_)
                  {
                  }
                  §§goto(addr86);
               }
               §§goto(addr79);
            }
            addr71:
            §§pop().scaleY = 1;
            if(!(_loc1_ && _loc1_))
            {
               addr79:
               dispatchEvent(new Event(HIDE_INFO,true,true));
            }
            §§goto(addr86);
         }
         §§push(this.plusIcon);
         if(!_loc1_)
         {
            §§push(1);
            if(_loc2_ || Boolean(this))
            {
               §§pop().scaleX = §§pop();
               if(!(_loc1_ && Boolean(this)))
               {
                  §§push(this.plusIcon);
               }
               addr86:
               return;
            }
         }
         §§goto(addr71);
      }
      
      public function set data(param1:PatrolViewVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_ || _loc3_)
               {
                  this._data = param1;
                  if(_loc2_)
                  {
                     this._isDirty = true;
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr52);
         }
         invalidateProperties();
         addr52:
      }
      
      override public function get measuredHeight() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(this.miniProgress.includeInLayout)
            {
               if(!(_loc2_ && Boolean(this)))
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
      
      private function _PatrolSideMenu_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.verticalAlign = "top";
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.gap = -3;
                  if(_loc3_)
                  {
                     _loc1_.mxmlContent = [this._PatrolSideMenu_Group2_i(),this._PatrolSideMenu_ProgressBarMini1_i()];
                     if(_loc3_ || _loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || Boolean(this))
                           {
                           }
                        }
                        §§goto(addr81);
                     }
                  }
               }
            }
         }
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _PatrolSideMenu_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.mouseEnabledWhereTransparent = false;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._PatrolSideMenu_BriskImageDynaLib1_c(),this._PatrolSideMenu_BriskImageDynaLib2_i(),this._PatrolSideMenu_BriskImageDynaLib3_i()];
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.addEventListener("click",this.__itemGroup_click);
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.addEventListener("rollOver",this.__itemGroup_rollOver);
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.addEventListener("rollOut",this.__itemGroup_rollOut);
                        if(_loc2_)
                        {
                           _loc1_.id = "itemGroup";
                           if(_loc3_)
                           {
                           }
                           §§goto(addr95);
                        }
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr95);
                  }
               }
            }
            §§goto(addr110);
         }
         this.itemGroup = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr110:
            BindingManager.executeBindings(this,"itemGroup",this.itemGroup);
            §§goto(addr95);
         }
         addr95:
         _loc1_.document = this;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _PatrolSideMenu_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaBmpSourceName = "questmarker_base";
            if(_loc3_)
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc3_ || _loc3_)
               {
               }
            }
            _loc1_.verticalCenter = 0;
            if(_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _PatrolSideMenu_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "patrolIcon_0";
               if(!_loc3_)
               {
                  _loc1_.bottom = 0;
                  if(!_loc3_)
                  {
                     _loc1_.right = 4;
                     if(_loc2_)
                     {
                     }
                     addr73:
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                           addr88:
                           BindingManager.executeBindings(this,"patrolIcon",this.patrolIcon);
                        }
                     }
                  }
               }
               §§goto(addr94);
            }
            this.patrolIcon = _loc1_;
            if(!_loc3_)
            {
               §§goto(addr88);
            }
            addr94:
            return _loc1_;
         }
         _loc1_.id = "patrolIcon";
         if(_loc2_ || _loc2_)
         {
            §§goto(addr73);
         }
         §§goto(addr88);
      }
      
      private function _PatrolSideMenu_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc2_)
            {
            }
            §§goto(addr82);
         }
         _loc1_.dynaBmpSourceName = "ui_mainbar_icon_add";
         if(_loc3_)
         {
            _loc1_.top = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.right = 3;
               if(!_loc2_)
               {
                  _loc1_.includeInLayout = false;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.visible = false;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.id = "plusIcon";
                        if(!(_loc2_ && _loc3_))
                        {
                           addr82:
                           if(!_loc1_.document)
                           {
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 addr92:
                                 _loc1_.document = this;
                                 if(_loc3_ || _loc3_)
                                 {
                                 }
                                 §§goto(addr119);
                              }
                           }
                           this.plusIcon = _loc1_;
                           if(_loc2_ && _loc3_)
                           {
                           }
                           §§goto(addr119);
                        }
                     }
                     addr119:
                     BindingManager.executeBindings(this,"plusIcon",this.plusIcon);
                     return _loc1_;
                  }
                  §§goto(addr92);
               }
            }
         }
         §§goto(addr82);
      }
      
      public function __itemGroup_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.onClick();
         }
      }
      
      public function __itemGroup_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.onMouseOver();
         }
      }
      
      public function __itemGroup_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.onMouseOut();
         }
      }
      
      private function _PatrolSideMenu_ProgressBarMini1_i() : ProgressBarMini
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ProgressBarMini = new ProgressBarMini();
         if(!_loc3_)
         {
            _loc1_.width = 40;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.revertProgress = true;
               if(!_loc3_)
               {
                  _loc1_.id = "miniProgress";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                        §§goto(addr73);
                     }
                     §§goto(addr63);
                  }
               }
            }
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr63:
            this.miniProgress = _loc1_;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr73);
         }
         addr73:
         BindingManager.executeBindings(this,"miniProgress",this.miniProgress);
         return _loc1_;
      }
      
      private function _PatrolSideMenu_Group3_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.left = -250;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.top = -5;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr99);
            }
            addr93:
            BindingManager.executeBindings(this,"menuContainer",this.menuContainer);
            §§goto(addr99);
         }
         _loc1_.id = "menuContainer";
         if(_loc2_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr99);
            }
            this.menuContainer = _loc1_;
            if(_loc2_ || _loc2_)
            {
            }
            addr99:
            return _loc1_;
         }
         §§goto(addr93);
      }
      
      [Bindable(event="propertyChange")]
      public function get itemGroup() : Group
      {
         return this._2131590956itemGroup;
      }
      
      public function set itemGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2131590956itemGroup;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               addr59:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemGroup",_loc2_,param1));
                  }
               }
            }
            §§goto(addr73);
         }
         this._2131590956itemGroup = param1;
         if(_loc4_ || Boolean(this))
         {
            §§goto(addr59);
         }
         addr73:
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
               if(!_loc3_)
               {
                  this._1784090142menuContainer = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"menuContainer",_loc2_,param1));
            }
         }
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
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._398457948miniProgress = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"miniProgress",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get patrolIcon() : BriskImageDynaLib
      {
         return this._1914490085patrolIcon;
      }
      
      public function set patrolIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1914490085patrolIcon;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._1914490085patrolIcon = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"patrolIcon",_loc2_,param1));
               }
            }
         }
         addr63:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1849499341plusIcon = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"plusIcon",_loc2_,param1));
         addr63:
      }
   }
}

