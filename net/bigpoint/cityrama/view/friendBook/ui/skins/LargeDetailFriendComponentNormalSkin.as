package net.bigpoint.cityrama.view.friendBook.ui.skins
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import mx.states.State;
   import net.bigpoint.cityrama.model.friends.vo.FriendVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.friendBook.ui.components.FriendLevelStarComponent;
   import net.bigpoint.cityrama.view.friendBook.ui.components.LargeDetailFriendComponent;
   import net.bigpoint.cityrama.view.friendBook.ui.event.Friend_Action_Event;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class LargeDetailFriendComponentNormalSkin extends SparkSkin implements IStateClient2
   {
      private var _1299216927backgroundPrint:BriskImageDynaLib;
      
      private var _1277980811bottomStickerComponent:Group;
      
      private var _1245745987deleteButton:DynamicImageButton;
      
      private var _2096547611friendLevelStarComponent:FriendLevelStarComponent;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:LargeDetailFriendComponent;
      
      public function LargeDetailFriendComponentNormalSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_ || _loc2_)
            {
               mx_internal::_document = this;
               if(!(_loc2_ && _loc1_))
               {
                  this.height = 250;
                  if(_loc1_)
                  {
                     this.measuredHeight = 240;
                     if(!_loc2_)
                     {
                        this.mxmlContent = [this._LargeDetailFriendComponentNormalSkin_Group1_c()];
                        if(_loc1_)
                        {
                           this.currentState = "up";
                           if(_loc2_ && Boolean(this))
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr136);
               }
               this.addEventListener("creationComplete",this.___LargeDetailFriendComponentNormalSkin_SparkSkin1_creationComplete);
               if(_loc2_)
               {
               }
            }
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
            §§goto(addr91);
         }
         this.addEventListener("addedToStage",this.___LargeDetailFriendComponentNormalSkin_SparkSkin1_addedToStage);
         if(_loc1_ || _loc1_)
         {
            addr91:
            §§goto(addr136);
         }
         addr136:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      private function enableVisuals() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this.deleteButton);
            if(_loc1_)
            {
               §§pop().visible = true;
               if(_loc1_)
               {
                  §§push(this.deleteButton);
               }
            }
            §§pop().toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.friendlist"),String("rcl.tooltips.friendlist.removefriend"));
            if(_loc2_ && _loc1_)
            {
            }
            §§goto(addr73);
         }
         this.friendLevelStarComponent.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.friendlist"),String("rcl.tooltips.friendlist.level"));
         addr73:
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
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
      
      private function deleteCall() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Friend_Action_Event = new Friend_Action_Event(Friend_Action_Event.CANCEL_FRIEND_EVENT,true);
         if(_loc3_ || _loc2_)
         {
            _loc1_.friendVo = this.hostComponent.data as FriendVo;
            if(_loc3_ || Boolean(_loc1_))
            {
               dispatchEvent(_loc1_);
               if(_loc3_)
               {
               }
               §§goto(addr65);
            }
         }
         this.deleteButton.visible = false;
         addr65:
      }
      
      override protected function measure() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.measure();
            if(!(_loc2_ && _loc2_))
            {
               §§push(this.deleteButton);
               if(_loc1_ || _loc2_)
               {
                  §§push(0);
                  if(_loc1_ || _loc1_)
                  {
                     §§pop().measuredWidth = §§pop();
                     if(_loc1_ || _loc2_)
                     {
                     }
                  }
                  addr71:
                  §§pop().measuredHeight = §§pop();
               }
               addr70:
               §§goto(addr71);
               §§push(0);
            }
            return;
         }
         §§goto(addr70);
         §§push(this.deleteButton);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.commitProperties();
            if(_loc2_ || _loc2_)
            {
               if(this.bottomStickerComponent)
               {
                  if(_loc2_)
                  {
                  }
                  addr66:
                  this.bottomStickerComponent.visible = true;
                  if(_loc1_)
                  {
                     addr84:
                     this.bottomStickerComponent.visible = false;
                  }
                  else
                  {
                     addr72:
                  }
               }
            }
            §§goto(addr88);
         }
         if(this.hostComponent.showBottomSticker)
         {
            if(_loc2_ || Boolean(this))
            {
               this.bottomStickerComponent.includeInLayout = true;
               if(!_loc1_)
               {
                  §§goto(addr66);
               }
               §§goto(addr84);
            }
            §§goto(addr72);
         }
         else
         {
            this.bottomStickerComponent.includeInLayout = false;
            if(_loc2_ || _loc2_)
            {
               §§goto(addr84);
            }
         }
         addr88:
      }
      
      private function _LargeDetailFriendComponentNormalSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._LargeDetailFriendComponentNormalSkin_Group2_i(),this._LargeDetailFriendComponentNormalSkin_BriskImageDynaLib1_i(),this._LargeDetailFriendComponentNormalSkin_BriskImageDynaLib2_i(),this._LargeDetailFriendComponentNormalSkin_FriendLevelStarComponent1_i(),this._LargeDetailFriendComponentNormalSkin_DynamicImageButton1_i(),this._LargeDetailFriendComponentNormalSkin_BriskMCDynaLib1_c()];
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr73);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr73:
         return _loc1_;
      }
      
      private function _LargeDetailFriendComponentNormalSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.bottom = 2;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._LargeDetailFriendComponentNormalSkin_StickyNoteComponent1_c()];
               if(_loc2_)
               {
               }
               §§goto(addr54);
            }
            addr49:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr54:
                  _loc1_.document = this;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     addr71:
                     this.bottomStickerComponent = _loc1_;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr87);
                  }
                  BindingManager.executeBindings(this,"bottomStickerComponent",this.bottomStickerComponent);
                  §§goto(addr87);
               }
               addr87:
               return _loc1_;
            }
            §§goto(addr71);
         }
         _loc1_.id = "bottomStickerComponent";
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr49);
         }
         §§goto(addr71);
      }
      
      private function _LargeDetailFriendComponentNormalSkin_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || _loc2_)
         {
            _loc1_.height = 75;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentWidth = 90;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr82);
            }
            addr77:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr82);
               }
            }
            §§goto(addr82);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_)
         {
            _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._LargeDetailFriendComponentNormalSkin_Array5_c);
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            addr82:
            _loc1_.document = this;
            return _loc1_;
         }
         §§goto(addr77);
      }
      
      private function _LargeDetailFriendComponentNormalSkin_Array5_c() : Array
      {
         return [this._LargeDetailFriendComponentNormalSkin_HGroup1_c()];
      }
      
      private function _LargeDetailFriendComponentNormalSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.gap = 0;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.verticalCenter = 4;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     addr80:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc3_)
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
            }
            §§goto(addr93);
         }
         _loc1_.mxmlContent = [this._LargeDetailFriendComponentNormalSkin_LocaLabel1_i()];
         if(_loc2_)
         {
            §§goto(addr80);
         }
         addr93:
         return _loc1_;
      }
      
      private function _LargeDetailFriendComponentNormalSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.bottom = 0;
            if(!_loc3_)
            {
               _loc1_.width = 180;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.maxWidth = 180;
                  if(_loc2_)
                  {
                     _loc1_.styleName = "largeDetailFriendComponentSubtextBig";
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.text = "text text";
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr93:
                  this.itemLabel = _loc1_;
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               _loc1_.id = "itemLabel";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr93);
               }
               _loc1_.document = this;
               if(!_loc3_)
               {
                  §§goto(addr93);
               }
            }
            §§goto(addr109);
         }
         BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
         addr109:
         return _loc1_;
      }
      
      private function _LargeDetailFriendComponentNormalSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.top = 6;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.dynaBmpSourceName = "polaroid_friend_big";
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr104);
               }
            }
            §§goto(addr98);
         }
         _loc1_.id = "backgroundPrint";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr98);
            }
         }
         this.backgroundPrint = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            addr98:
            BindingManager.executeBindings(this,"backgroundPrint",this.backgroundPrint);
            §§goto(addr104);
         }
         addr104:
         return _loc1_;
      }
      
      private function _LargeDetailFriendComponentNormalSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.verticalCenter = -12;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.id = "image";
                  if(_loc2_)
                  {
                  }
                  addr74:
                  this.image = _loc1_;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     BindingManager.executeBindings(this,"image",this.image);
                  }
               }
               addr69:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  §§goto(addr74);
               }
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr69);
            }
         }
         §§goto(addr74);
      }
      
      private function _LargeDetailFriendComponentNormalSkin_FriendLevelStarComponent1_i() : FriendLevelStarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:FriendLevelStarComponent = new FriendLevelStarComponent();
         if(!_loc2_)
         {
            _loc1_.top = 6;
            if(!_loc2_)
            {
               _loc1_.left = 10;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr75);
            }
            §§goto(addr64);
         }
         _loc1_.id = "friendLevelStarComponent";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               §§goto(addr69);
            }
            §§goto(addr64);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            addr64:
            this.friendLevelStarComponent = _loc1_;
            if(_loc3_)
            {
               addr69:
               BindingManager.executeBindings(this,"friendLevelStarComponent",this.friendLevelStarComponent);
            }
            addr75:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _LargeDetailFriendComponentNormalSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_)
         {
            _loc1_.styleName = "deleteButton";
            if(_loc2_)
            {
            }
            addr58:
            _loc1_.id = "deleteButton";
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr95);
               }
               §§goto(addr90);
            }
            _loc1_.document = this;
            if(_loc2_ || _loc2_)
            {
               addr90:
               this.deleteButton = _loc1_;
               if(_loc2_)
               {
               }
            }
            §§goto(addr95);
         }
         _loc1_.right = 39;
         if(!_loc3_)
         {
            _loc1_.top = -2;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr95);
         }
         _loc1_.addEventListener("mouseUp",this.__deleteButton_mouseUp);
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr58);
         }
         addr95:
         BindingManager.executeBindings(this,"deleteButton",this.deleteButton);
         return _loc1_;
      }
      
      public function __deleteButton_mouseUp(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.deleteCall();
         }
      }
      
      private function _LargeDetailFriendComponentNormalSkin_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.top = 0;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr73);
               }
            }
            _loc1_.dynaMCSourceName = "stickytape_top";
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr73);
         }
         _loc1_.document = this;
         addr73:
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
            }
         }
         return _loc1_;
      }
      
      public function ___LargeDetailFriendComponentNormalSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.handleCreationComplete(param1);
         }
      }
      
      public function ___LargeDetailFriendComponentNormalSkin_SparkSkin1_addedToStage(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.enableVisuals();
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
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1299216927backgroundPrint = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundPrint",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bottomStickerComponent() : Group
      {
         return this._1277980811bottomStickerComponent;
      }
      
      public function set bottomStickerComponent(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1277980811bottomStickerComponent;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1277980811bottomStickerComponent = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomStickerComponent",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get deleteButton() : DynamicImageButton
      {
         return this._1245745987deleteButton;
      }
      
      public function set deleteButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1245745987deleteButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1245745987deleteButton = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"deleteButton",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get friendLevelStarComponent() : FriendLevelStarComponent
      {
         return this._2096547611friendLevelStarComponent;
      }
      
      public function set friendLevelStarComponent(param1:FriendLevelStarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2096547611friendLevelStarComponent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            §§goto(addr62);
         }
         this._2096547611friendLevelStarComponent = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"friendLevelStarComponent",_loc2_,param1));
         addr62:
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
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._100313435image = param1;
                  if(!(_loc4_ && _loc3_))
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
         addr72:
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
               if(!_loc4_)
               {
                  this._2135689121itemLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
            }
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : LargeDetailFriendComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:LargeDetailFriendComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this._213507019hostComponent = param1;
         if(_loc4_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
         }
         addr73:
      }
   }
}

