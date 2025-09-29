package net.bigpoint.cityrama.view.friendBook.ui.components
{
   import mx.core.IFlexModuleFactory;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import spark.components.Group;
   
   public class FriendGIFTComponent extends Group
   {
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function FriendGIFTComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(_loc1_ && _loc2_)
               {
               }
               addr63:
               this.mxmlContent = [this._FriendGIFTComponent_Group2_c()];
            }
            §§goto(addr68);
         }
         this.width = 134;
         if(_loc2_)
         {
            this.height = 163;
            if(_loc1_)
            {
            }
            addr68:
            return;
         }
         §§goto(addr63);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && Boolean(param1)))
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
         if(_loc1_ || _loc2_)
         {
            super.initialize();
         }
      }
      
      private function _FriendGIFTComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._FriendGIFTComponent_BriskImageDynaLib1_c(),this._FriendGIFTComponent_BriskImageDynaLib2_c(),this._FriendGIFTComponent_BriskMCDynaLib1_c(),this._FriendGIFTComponent_MultistateButton1_c()];
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _FriendGIFTComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(_loc2_)
            {
            }
            §§goto(addr37);
         }
         _loc1_.dynaBmpSourceName = "postit_bg_blue";
         if(_loc3_)
         {
            addr37:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr47:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr47);
      }
      
      private function _FriendGIFTComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.top = 6;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            _loc1_.dynaBmpSourceName = "polaroid_gifiting_disabled";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _FriendGIFTComponent_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.top = 0;
               if(_loc3_)
               {
               }
            }
            §§goto(addr58);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr58:
            _loc1_.dynaMCSourceName = "stickytape_top";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr73:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _FriendGIFTComponent_MultistateButton1_c() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc2_)
         {
            _loc1_.enabled = false;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.useSmallSkin = true;
               if(_loc2_ && Boolean(this))
               {
               }
               addr104:
               _loc1_.document = this;
               §§goto(addr107);
            }
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
            }
            addr107:
            return _loc1_;
         }
         _loc1_.bottom = 6;
         if(_loc3_)
         {
            _loc1_.width = 82;
            if(_loc3_ || _loc2_)
            {
            }
            addr94:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr104);
               }
            }
            §§goto(addr104);
         }
         _loc1_.imageNameLeft = "button_icon_closed";
         if(_loc3_ || _loc2_)
         {
            _loc1_.libNameLeft = "gui_popups_FriendBook";
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr104);
         }
         §§goto(addr94);
      }
   }
}

