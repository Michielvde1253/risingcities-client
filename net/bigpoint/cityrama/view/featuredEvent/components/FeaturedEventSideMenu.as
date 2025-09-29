package net.bigpoint.cityrama.view.featuredEvent.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import spark.components.Group;
   import spark.components.VGroup;
   
   public class FeaturedEventSideMenu extends Group
   {
      public static const SHOW_INFO:String = "SHOW_INFO";
      
      public static const HIDE_INFO:String = "HIDE_INFO";
      
      public static const CLICK_INFO:String = "CLICK_INFO";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         SHOW_INFO = "SHOW_INFO";
         if(!(_loc2_ && FeaturedEventSideMenu))
         {
            HIDE_INFO = "HIDE_INFO";
            if(_loc2_ && FeaturedEventSideMenu)
            {
            }
         }
         CLICK_INFO = "CLICK_INFO";
      }
      
      private var _1407296862featuredEventButton:DynamicImageButton;
      
      private var _1784090142menuContainer:Group;
      
      private var _1844873785newIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function FeaturedEventSideMenu()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc2_ && _loc1_)
            {
            }
            §§goto(addr52);
         }
         mx_internal::_document = this;
         if(!(_loc2_ && _loc1_))
         {
            addr52:
            this.minWidth = 55;
            if(!(_loc2_ && Boolean(this)))
            {
               this.minHeight = 53;
               if(!_loc2_)
               {
                  addr67:
                  this.mxmlContent = [this._FeaturedEventSideMenu_VGroup1_c(),this._FeaturedEventSideMenu_Group3_i()];
               }
            }
            return;
         }
         §§goto(addr67);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      private function onClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            dispatchEvent(new Event(CLICK_INFO,true,true));
         }
      }
      
      private function onMouseOver() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            dispatchEvent(new Event(SHOW_INFO,true,true));
         }
      }
      
      private function onMouseOut() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            dispatchEvent(new Event(HIDE_INFO,true,true));
         }
      }
      
      public function set showNewIcon(param1:Boolean) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            this.newIcon.includeInLayout = this.newIcon.visible = param1;
         }
      }
      
      override public function get measuredHeight() : Number
      {
         return this.minHeight;
      }
      
      override public function get measuredWidth() : Number
      {
         return this.minWidth;
      }
      
      private function _FeaturedEventSideMenu_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.measuredWidth = 55;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.measuredHeight = 53;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr75);
            }
            §§goto(addr70);
         }
         _loc1_.mxmlContent = [this._FeaturedEventSideMenu_Group2_c()];
         if(!_loc3_)
         {
            addr70:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr75);
               }
            }
            §§goto(addr75);
         }
         addr75:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FeaturedEventSideMenu_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.mouseEnabledWhereTransparent = false;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._FeaturedEventSideMenu_BriskImageDynaLib1_c(),this._FeaturedEventSideMenu_DynamicImageButton1_i(),this._FeaturedEventSideMenu_BriskImageDynaLib2_i()];
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr64);
            }
            _loc1_.addEventListener("click",this.___FeaturedEventSideMenu_Group2_click);
            if(_loc2_)
            {
               §§goto(addr64);
            }
            addr100:
            _loc1_.document = this;
            §§goto(addr64);
         }
         _loc1_.addEventListener("rollOut",this.___FeaturedEventSideMenu_Group2_rollOut);
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
               }
            }
            addr64:
            _loc1_.addEventListener("rollOver",this.___FeaturedEventSideMenu_Group2_rollOver);
            if(_loc2_)
            {
            }
            return _loc1_;
         }
         §§goto(addr100);
      }
      
      private function _FeaturedEventSideMenu_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "questmarker_base";
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.dynaLibName = "gui_ui_questSide";
         if(!_loc2_)
         {
            addr42:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr47:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr47);
      }
      
      private function _FeaturedEventSideMenu_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc3_)
         {
            _loc1_.styleName = "featuredEventButton";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.width = 52;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.height = 60;
                  if(!_loc3_)
                  {
                     _loc1_.top = -2;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr104);
                  }
                  addr88:
                  _loc1_.document = this;
                  if(!_loc3_)
                  {
                     addr93:
                     this.featuredEventButton = _loc1_;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr104);
                  }
                  §§goto(addr98);
               }
               addr61:
               _loc1_.id = "featuredEventButton";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr98:
               BindingManager.executeBindings(this,"featuredEventButton",this.featuredEventButton);
               §§goto(addr104);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr88);
               }
               addr104:
               return _loc1_;
            }
            §§goto(addr93);
         }
         _loc1_.left = 5;
         if(!_loc3_)
         {
            §§goto(addr61);
         }
         §§goto(addr88);
      }
      
      private function _FeaturedEventSideMenu_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.smoothing = true;
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "symbol_new_small";
               if(_loc3_)
               {
               }
               §§goto(addr77);
            }
            _loc1_.dynaLibName = "gui_ui_questSide";
            if(!_loc2_)
            {
               _loc1_.left = -2;
               if(!_loc2_)
               {
                  _loc1_.top = -1;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr72:
                  _loc1_.id = "newIcon";
                  if(!_loc2_)
                  {
                     §§goto(addr77);
                  }
                  §§goto(addr109);
               }
            }
            §§goto(addr82);
         }
         _loc1_.includeInLayout = false;
         if(!_loc2_)
         {
            _loc1_.visible = false;
            if(!_loc2_)
            {
               §§goto(addr72);
            }
            addr77:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr82:
                  _loc1_.document = this;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr115);
               }
               §§goto(addr109);
            }
            this.newIcon = _loc1_;
            if(_loc3_ || _loc2_)
            {
               addr109:
               BindingManager.executeBindings(this,"newIcon",this.newIcon);
               §§goto(addr115);
            }
            addr115:
            return _loc1_;
         }
         §§goto(addr109);
      }
      
      public function ___FeaturedEventSideMenu_Group2_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.onClick();
         }
      }
      
      public function ___FeaturedEventSideMenu_Group2_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.onMouseOver();
         }
      }
      
      public function ___FeaturedEventSideMenu_Group2_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.onMouseOut();
         }
      }
      
      private function _FeaturedEventSideMenu_Group3_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.left = -250;
            if(!_loc3_)
            {
               _loc1_.top = -5;
               if(!_loc3_)
               {
                  _loc1_.id = "menuContainer";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                     addr68:
                     this.menuContainer = _loc1_;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr78:
                  BindingManager.executeBindings(this,"menuContainer",this.menuContainer);
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr68);
         }
         §§goto(addr78);
      }
      
      [Bindable(event="propertyChange")]
      public function get featuredEventButton() : DynamicImageButton
      {
         return this._1407296862featuredEventButton;
      }
      
      public function set featuredEventButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1407296862featuredEventButton;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1407296862featuredEventButton = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"featuredEventButton",_loc2_,param1));
            }
         }
         addr72:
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
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1784090142menuContainer = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"menuContainer",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get newIcon() : BriskImageDynaLib
      {
         return this._1844873785newIcon;
      }
      
      public function set newIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1844873785newIcon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1844873785newIcon = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newIcon",_loc2_,param1));
         addr62:
      }
   }
}

