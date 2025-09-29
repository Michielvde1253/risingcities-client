package net.bigpoint.cityrama.view.common.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import spark.components.Group;
   import spark.components.TabBar;
   import spark.skins.SparkSkin;
   
   public class TabbedPaperPopupSkin extends SparkSkin implements IStateClient2
   {
      private var _1906413305backButton:DynamicImageButton;
      
      private var _312699062closeButton:DynamicImageButton;
      
      private var _809612678contentGroup:Group;
      
      private var _216916822sideMenu:Group;
      
      private var _881418178tabBar:TabBar;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:PaperPopupWindow;
      
      public function TabbedPaperPopupSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.width = 775;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr127);
               }
               this.height = 440;
               if(!(_loc1_ && Boolean(this)))
               {
                  this.mxmlContent = [this._TabbedPaperPopupSkin_Group1_i(),this._TabbedPaperPopupSkin_Group2_c()];
                  if(_loc2_)
                  {
                  }
               }
            }
            this.currentState = "normal";
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr127);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         }),new State({
            "name":"inactive",
            "overrides":[]
         }),new State({
            "name":"disabledWithControlBar",
            "overrides":[]
         }),new State({
            "name":"normalWithControlBar",
            "overrides":[]
         }),new State({
            "name":"inactiveWithControlBar",
            "overrides":[]
         })];
         addr127:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ && Boolean(param1))
            {
            }
            §§goto(addr61);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_ || Boolean(param1))
            {
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
         addr61:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      private function _TabbedPaperPopupSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.left = 760;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.width = 80;
               if(_loc2_)
               {
                  _loc1_.top = 40;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr66);
               }
            }
            _loc1_.bottom = 18;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "sideMenu";
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr66);
               }
            }
            §§goto(addr66);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            addr66:
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr109);
            }
            this.sideMenu = _loc1_;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr103:
               BindingManager.executeBindings(this,"sideMenu",this.sideMenu);
            }
            addr109:
            return _loc1_;
         }
         §§goto(addr103);
      }
      
      private function _TabbedPaperPopupSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr76);
            }
         }
         _loc1_.mxmlContent = [this._TabbedPaperPopupSkin_Group3_c(),this._TabbedPaperPopupSkin_TabBar1_i()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _TabbedPaperPopupSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 775;
            if(_loc3_)
            {
            }
            §§goto(addr66);
         }
         _loc1_.height = 413;
         if(!_loc3_)
         {
            _loc1_.bottom = 0;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._TabbedPaperPopupSkin_BriskImageDynaLib1_c(),this._TabbedPaperPopupSkin_Group4_i(),this._TabbedPaperPopupSkin_DynamicImageButton1_i(),this._TabbedPaperPopupSkin_DynamicImageButton2_i()];
               if(!_loc3_)
               {
                  §§goto(addr66);
               }
            }
         }
         addr66:
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _TabbedPaperPopupSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "tabbed_layer_bg";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr90);
                  }
               }
            }
            §§goto(addr87);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               addr87:
               _loc1_.document = this;
               §§goto(addr90);
            }
         }
         addr90:
         return _loc1_;
      }
      
      private function _TabbedPaperPopupSkin_Group4_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.left = 20;
            if(_loc3_ || _loc2_)
            {
               _loc1_.right = 20;
               if(!_loc2_)
               {
                  _loc1_.top = 55;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.bottom = 14;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr109);
                  }
                  _loc1_.maxWidth = 754;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr104:
                  this.contentGroup = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr109);
               }
               _loc1_.id = "contentGroup";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr109);
                  }
                  §§goto(addr104);
               }
            }
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr104);
         }
         addr109:
         BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
         return _loc1_;
      }
      
      private function _TabbedPaperPopupSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.styleName = "back";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.top = 26;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.left = 16;
                  if(_loc3_)
                  {
                     _loc1_.visible = false;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr89:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr105);
               }
               addr94:
               this.backButton = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr105);
            }
            BindingManager.executeBindings(this,"backButton",this.backButton);
            §§goto(addr105);
         }
         _loc1_.id = "backButton";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr89);
               }
            }
            §§goto(addr94);
         }
         addr105:
         return _loc1_;
      }
      
      private function _TabbedPaperPopupSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "close";
            if(!_loc3_)
            {
               _loc1_.top = 20;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr104);
            }
            _loc1_.right = 13;
            if(_loc2_ || _loc3_)
            {
               _loc1_.id = "closeButton";
               if(!(_loc3_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
               addr98:
               BindingManager.executeBindings(this,"closeButton",this.closeButton);
               §§goto(addr104);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr104);
         }
         this.closeButton = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr98);
         }
         addr104:
         return _loc1_;
      }
      
      private function _TabbedPaperPopupSkin_TabBar1_i() : TabBar
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TabBar = new TabBar();
         if(!_loc2_)
         {
            _loc1_.requireSelection = true;
            if(_loc3_ || _loc2_)
            {
            }
            addr95:
            BindingManager.executeBindings(this,"tabBar",this.tabBar);
            §§goto(addr101);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.top = 16;
            if(_loc3_)
            {
               _loc1_.left = 0;
               if(_loc2_)
               {
               }
               §§goto(addr63);
            }
            this.tabBar = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr95);
         }
         _loc1_.setStyle("skinClass",PopupTabBarSkin);
         if(_loc3_)
         {
            addr63:
            _loc1_.id = "tabBar";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr101);
               }
            }
            _loc1_.document = this;
            if(_loc2_ && _loc2_)
            {
            }
            addr101:
            return _loc1_;
         }
         §§goto(addr95);
      }
      
      [Bindable(event="propertyChange")]
      public function get backButton() : DynamicImageButton
      {
         return this._1906413305backButton;
      }
      
      public function set backButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1906413305backButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1906413305backButton = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backButton",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get closeButton() : DynamicImageButton
      {
         return this._312699062closeButton;
      }
      
      public function set closeButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._312699062closeButton;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._312699062closeButton = param1;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"closeButton",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get contentGroup() : Group
      {
         return this._809612678contentGroup;
      }
      
      public function set contentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._809612678contentGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._809612678contentGroup = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get sideMenu() : Group
      {
         return this._216916822sideMenu;
      }
      
      public function set sideMenu(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._216916822sideMenu;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(this))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sideMenu",_loc2_,param1));
                  }
               }
            }
            §§goto(addr73);
         }
         this._216916822sideMenu = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            §§goto(addr54);
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get tabBar() : TabBar
      {
         return this._881418178tabBar;
      }
      
      public function set tabBar(param1:TabBar) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._881418178tabBar;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._881418178tabBar = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tabBar",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : PaperPopupWindow
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:PaperPopupWindow) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._213507019hostComponent = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
      }
   }
}

