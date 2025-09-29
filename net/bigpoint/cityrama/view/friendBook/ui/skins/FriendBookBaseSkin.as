package net.bigpoint.cityrama.view.friendBook.ui.skins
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
   import spark.skins.SparkSkin;
   
   public class FriendBookBaseSkin extends SparkSkin implements IStateClient2
   {
      private var _1906413305backButton:DynamicImageButton;
      
      private var _312699062closeButton:DynamicImageButton;
      
      private var _809612678contentGroup:Group;
      
      private var _216916822sideMenu:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:PaperPopupWindow;
      
      public function FriendBookBaseSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc2_ && _loc1_)
            {
            }
            §§goto(addr70);
         }
         mx_internal::_document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            this.width = 774;
            if(!_loc2_)
            {
               this.height = 415;
               if(!_loc2_)
               {
                  this.mxmlContent = [this._FriendBookBaseSkin_Group1_i(),this._FriendBookBaseSkin_BriskImageDynaLib1_c(),this._FriendBookBaseSkin_Group2_i(),this._FriendBookBaseSkin_Group3_c(),this._FriendBookBaseSkin_Group4_c()];
                  if(_loc1_)
                  {
                     §§goto(addr70);
                  }
               }
            }
         }
         addr70:
         this.currentState = "normal";
         if(_loc1_)
         {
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
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc2_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(param1))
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
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      private function _FriendBookBaseSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.left = 755;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.width = 80;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.top = 30;
                  if(_loc3_)
                  {
                     _loc1_.bottom = 18;
                     if(_loc3_)
                     {
                        _loc1_.id = "sideMenu";
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.document = this;
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               addr99:
               BindingManager.executeBindings(this,"sideMenu",this.sideMenu);
            }
            §§goto(addr105);
         }
         this.sideMenu = _loc1_;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr99);
         }
         addr105:
         return _loc1_;
      }
      
      private function _FriendBookBaseSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr49);
         }
         _loc1_.dynaBmpSourceName = "layerbase_bottom";
         if(!_loc3_)
         {
            addr49:
            _loc1_.width = 774;
            if(_loc2_ || _loc2_)
            {
               addr59:
               _loc1_.height = 415;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.bottom = 0;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.left = 0;
                     if(_loc3_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr99);
            }
            _loc1_.document = this;
            addr99:
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      private function _FriendBookBaseSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.left = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.right = 0;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.top = -14;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.bottom = 10;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr100);
                  }
               }
               _loc1_.id = "contentGroup";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr84:
                  this.contentGroup = _loc1_;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr100);
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               §§goto(addr84);
            }
         }
         BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
         addr100:
         return _loc1_;
      }
      
      private function _FriendBookBaseSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.width = 28;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.height = 26;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.top = 30;
                  if(!_loc3_)
                  {
                     _loc1_.left = 18;
                     if(_loc2_ || _loc3_)
                     {
                     }
                     addr90:
                     _loc1_.document = this;
                  }
                  _loc1_.mxmlContent = [this._FriendBookBaseSkin_DynamicImageButton1_i()];
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr90);
               }
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr90);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _FriendBookBaseSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc3_)
         {
            _loc1_.styleName = "back";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.verticalCenter = 0;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr71);
            }
            §§goto(addr61);
         }
         _loc1_.visible = false;
         if(!(_loc3_ && Boolean(this)))
         {
            addr61:
            _loc1_.id = "backButton";
            if(_loc2_ || _loc2_)
            {
               §§goto(addr71);
            }
            addr71:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr103);
               }
            }
            this.backButton = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr103);
         }
         addr103:
         BindingManager.executeBindings(this,"backButton",this.backButton);
         return _loc1_;
      }
      
      private function _FriendBookBaseSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.width = 25;
            if(_loc2_)
            {
               _loc1_.height = 24;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr85);
            }
            _loc1_.top = 20;
            if(_loc2_)
            {
            }
            §§goto(addr85);
         }
         _loc1_.right = 20;
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._FriendBookBaseSkin_DynamicImageButton2_i()];
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr85);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr85);
            }
         }
         addr85:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FriendBookBaseSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_)
         {
            _loc1_.styleName = "close";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.verticalCenter = 0;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.id = "closeButton";
                     if(!(_loc3_ && _loc3_))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || Boolean(this))
                           {
                           }
                        }
                        addr88:
                        this.closeButton = _loc1_;
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                     _loc1_.document = this;
                     if(!_loc3_)
                     {
                        §§goto(addr88);
                     }
                  }
               }
            }
            §§goto(addr104);
         }
         BindingManager.executeBindings(this,"closeButton",this.closeButton);
         addr104:
         return _loc1_;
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
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1906413305backButton = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backButton",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get closeButton() : DynamicImageButton
      {
         return this._312699062closeButton;
      }
      
      public function set closeButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._312699062closeButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"closeButton",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._312699062closeButton = param1;
         if(_loc3_ || Boolean(param1))
         {
            §§goto(addr48);
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get contentGroup() : Group
      {
         return this._809612678contentGroup;
      }
      
      public function set contentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._809612678contentGroup;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               addr70:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
            }
            §§goto(addr78);
         }
         this._809612678contentGroup = param1;
         if(_loc4_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  §§goto(addr70);
               }
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get sideMenu() : Group
      {
         return this._216916822sideMenu;
      }
      
      public function set sideMenu(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._216916822sideMenu;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._216916822sideMenu = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sideMenu",_loc2_,param1));
            }
         }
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
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
   }
}

