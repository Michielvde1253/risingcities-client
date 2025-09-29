package net.bigpoint.cityrama.view.friendBook.ui.skins
{
   import com.greensock.TweenMax;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.friendBook.ui.components.FriendLevelStarComponent;
   import net.bigpoint.cityrama.view.friendBook.ui.components.LargeDetailFriendComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class LargeDetailFriendComponentNormalOwnSkin extends SparkSkin implements IStateClient2
   {
      private var _1299216927backgroundPrint:BriskImageDynaLib;
      
      private var _1277980811bottomStickerComponent:Group;
      
      private var _2096547611friendLevelStarComponent:FriendLevelStarComponent;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:LargeDetailFriendComponent;
      
      public function LargeDetailFriendComponentNormalOwnSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(!(_loc1_ && _loc1_))
               {
                  this.height = 250;
                  if(_loc2_ || Boolean(this))
                  {
                     this.measuredHeight = 240;
                     if(_loc1_ && _loc1_)
                     {
                     }
                  }
                  §§goto(addr125);
               }
            }
            this.mxmlContent = [this._LargeDetailFriendComponentNormalOwnSkin_Group1_c()];
            if(_loc2_)
            {
            }
            §§goto(addr73);
         }
         this.currentState = "up";
         if(_loc2_)
         {
            addr73:
            this.addEventListener("creationComplete",this.___LargeDetailFriendComponentNormalOwnSkin_SparkSkin1_creationComplete);
            if(_loc2_)
            {
               states = [new State({
                  "name":"up",
                  "overrides":[]
               }),new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"over",
                  "overrides":[]
               }),new State({
                  "name":"down",
                  "overrides":[]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               })];
            }
            §§goto(addr125);
         }
         addr125:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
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
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            TweenMax.to(this.image,0,{"glowFilter":{
               "color":11462643,
               "alpha":1,
               "blurX":2,
               "blurY":2,
               "strength":20
            }});
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.commitProperties();
            if(_loc2_ || _loc2_)
            {
               if(this.bottomStickerComponent)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr73);
            }
            if(this.hostComponent.showBottomSticker)
            {
               if(!_loc1_)
               {
                  this.bottomStickerComponent.includeInLayout = true;
                  if(!_loc1_)
                  {
                     this.bottomStickerComponent.visible = true;
                     if(_loc1_)
                     {
                     }
                  }
               }
            }
            else
            {
               this.bottomStickerComponent.includeInLayout = false;
               if(_loc1_)
               {
               }
            }
            §§goto(addr73);
         }
         this.bottomStickerComponent.visible = false;
         addr73:
      }
      
      private function _LargeDetailFriendComponentNormalOwnSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._LargeDetailFriendComponentNormalOwnSkin_Group2_i(),this._LargeDetailFriendComponentNormalOwnSkin_BriskImageDynaLib1_i(),this._LargeDetailFriendComponentNormalOwnSkin_BriskImageDynaLib2_i(),this._LargeDetailFriendComponentNormalOwnSkin_FriendLevelStarComponent1_i(),this._LargeDetailFriendComponentNormalOwnSkin_BriskMCDynaLib1_c()];
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr76);
            }
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _LargeDetailFriendComponentNormalOwnSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.bottom = 2;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.mxmlContent = [this._LargeDetailFriendComponentNormalOwnSkin_StickyNoteComponent1_c()];
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.id = "bottomStickerComponent";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                     addr75:
                     this.bottomStickerComponent = _loc1_;
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc2_)
               {
                  §§goto(addr75);
               }
            }
            §§goto(addr91);
         }
         BindingManager.executeBindings(this,"bottomStickerComponent",this.bottomStickerComponent);
         addr91:
         return _loc1_;
      }
      
      private function _LargeDetailFriendComponentNormalOwnSkin_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.height = 75;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.percentWidth = 90;
               if(_loc2_)
               {
               }
               addr72:
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr85);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_)
         {
            _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._LargeDetailFriendComponentNormalOwnSkin_Array5_c);
            if(_loc2_ && _loc2_)
            {
            }
            addr85:
            return _loc1_;
         }
         §§goto(addr72);
      }
      
      private function _LargeDetailFriendComponentNormalOwnSkin_Array5_c() : Array
      {
         return [this._LargeDetailFriendComponentNormalOwnSkin_HGroup1_c()];
      }
      
      private function _LargeDetailFriendComponentNormalOwnSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.gap = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.verticalCenter = 4;
               if(!_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_)
                  {
                  }
               }
               addr64:
               _loc1_.mxmlContent = [this._LargeDetailFriendComponentNormalOwnSkin_LocaLabel1_i()];
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr84);
               }
            }
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               §§goto(addr64);
            }
         }
         _loc1_.document = this;
         addr84:
         return _loc1_;
      }
      
      private function _LargeDetailFriendComponentNormalOwnSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.bottom = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.width = 180;
               if(_loc3_)
               {
                  _loc1_.maxWidth = 180;
                  if(_loc2_)
                  {
                  }
                  addr109:
                  BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
               }
               §§goto(addr115);
            }
            _loc1_.styleName = "largeDetailFriendComponentSubtextBig";
            if(_loc3_)
            {
            }
            §§goto(addr99);
         }
         _loc1_.text = "text text";
         if(_loc3_)
         {
            _loc1_.id = "itemLabel";
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.document = this;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
               }
               addr99:
               this.itemLabel = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§goto(addr109);
               }
               §§goto(addr115);
            }
            addr115:
            return _loc1_;
         }
         §§goto(addr109);
      }
      
      private function _LargeDetailFriendComponentNormalOwnSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.top = 6;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.dynaBmpSourceName = "polaroid_myself_big";
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr104);
               }
               §§goto(addr88);
            }
            addr71:
            _loc1_.document = this;
            if(_loc2_ || _loc2_)
            {
               §§goto(addr88);
            }
            §§goto(addr98);
         }
         _loc1_.id = "backgroundPrint";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr71);
               }
               §§goto(addr98);
            }
            addr88:
            this.backgroundPrint = _loc1_;
            if(!(_loc3_ && Boolean(this)))
            {
               addr98:
               BindingManager.executeBindings(this,"backgroundPrint",this.backgroundPrint);
            }
            §§goto(addr104);
         }
         addr104:
         return _loc1_;
      }
      
      private function _LargeDetailFriendComponentNormalOwnSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.verticalCenter = -12;
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.id = "image";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     addr78:
                     this.image = _loc1_;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  BindingManager.executeBindings(this,"image",this.image);
               }
            }
            _loc1_.document = this;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr78);
            }
         }
         return _loc1_;
      }
      
      private function _LargeDetailFriendComponentNormalOwnSkin_FriendLevelStarComponent1_i() : FriendLevelStarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:FriendLevelStarComponent = new FriendLevelStarComponent();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.top = 6;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.left = 10;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.id = "friendLevelStarComponent";
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr95);
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.document = this;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr95);
               }
            }
            this.friendLevelStarComponent = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr95);
         }
         BindingManager.executeBindings(this,"friendLevelStarComponent",this.friendLevelStarComponent);
         addr95:
         return _loc1_;
      }
      
      private function _LargeDetailFriendComponentNormalOwnSkin_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.top = 0;
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                  }
                  addr78:
                  _loc1_.document = this;
               }
            }
            _loc1_.dynaMCSourceName = "stickytape_top";
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§goto(addr78);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      public function ___LargeDetailFriendComponentNormalOwnSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get backgroundPrint() : BriskImageDynaLib
      {
         return this._1299216927backgroundPrint;
      }
      
      public function set backgroundPrint(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1299216927backgroundPrint;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     addr55:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundPrint",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1299216927backgroundPrint = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get bottomStickerComponent() : Group
      {
         return this._1277980811bottomStickerComponent;
      }
      
      public function set bottomStickerComponent(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1277980811bottomStickerComponent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1277980811bottomStickerComponent = param1;
                  if(_loc4_)
                  {
                  }
                  addr42:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomStickerComponent",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     §§goto(addr42);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get friendLevelStarComponent() : FriendLevelStarComponent
      {
         return this._2096547611friendLevelStarComponent;
      }
      
      public function set friendLevelStarComponent(param1:FriendLevelStarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2096547611friendLevelStarComponent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr55:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"friendLevelStarComponent",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._2096547611friendLevelStarComponent = param1;
         if(!_loc3_)
         {
            §§goto(addr49);
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get image() : BriskImageDynaLib
      {
         return this._100313435image;
      }
      
      public function set image(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._100313435image;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     addr55:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._100313435image = param1;
         if(!_loc3_)
         {
            §§goto(addr49);
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get itemLabel() : LocaLabel
      {
         return this._2135689121itemLabel;
      }
      
      public function set itemLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2135689121itemLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._2135689121itemLabel = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  §§goto(addr54);
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : LargeDetailFriendComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:LargeDetailFriendComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr72);
         }
         this._213507019hostComponent = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr72:
      }
   }
}

