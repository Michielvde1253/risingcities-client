package net.bigpoint.cityrama.view.friendBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import spark.components.Group;
   
   public class FriendBonusLocked extends Group
   {
      private var _100313435image:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function FriendBonusLocked()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
            if(_loc2_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(_loc1_ && Boolean(this))
               {
               }
               §§goto(addr63);
            }
         }
         this.mxmlContent = [this._FriendBonusLocked_Group2_c()];
         addr63:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      private function _FriendBonusLocked_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._FriendBonusLocked_BriskImageDynaLib1_c(),this._FriendBonusLocked_BriskImageDynaLib2_i(),this._FriendBonusLocked_BriskImageDynaLib3_c(),this._FriendBonusLocked_BriskMCDynaLib1_c()];
            if(_loc3_)
            {
            }
            §§goto(addr60);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
            }
         }
         addr60:
         return _loc1_;
      }
      
      private function _FriendBonusLocked_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || _loc3_)
               {
               }
               addr69:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr74:
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.top = 6;
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "architect_postit_blocked";
               if(_loc3_)
               {
                  §§goto(addr69);
               }
               §§goto(addr74);
            }
         }
         return _loc1_;
      }
      
      private function _FriendBonusLocked_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.verticalCenter = -12;
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.id = "image";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr79);
            }
            §§goto(addr68);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr68:
            this.image = _loc1_;
            if(!_loc3_)
            {
               addr73:
               BindingManager.executeBindings(this,"image",this.image);
            }
            addr79:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _FriendBonusLocked_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.verticalCenter = 2;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.horizontalCenter = -2;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.dynaBmpSourceName = "architect_icon_blocked";
                     if(_loc3_ && _loc3_)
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
            }
            §§goto(addr81);
         }
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _FriendBonusLocked_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.top = 0;
               if(_loc2_)
               {
               }
               §§goto(addr63);
            }
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         _loc1_.document = this;
         addr63:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
            }
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get image() : BriskImageDynaLib
      {
         return this._100313435image;
      }
      
      public function set image(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._100313435image;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._100313435image = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
            }
         }
      }
   }
}

