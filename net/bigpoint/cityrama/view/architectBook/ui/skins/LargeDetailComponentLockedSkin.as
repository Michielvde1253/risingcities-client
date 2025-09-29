package net.bigpoint.cityrama.view.architectBook.ui.skins
{
   import com.greensock.TweenMax;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.architectBook.ui.components.LargeDetailComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class LargeDetailComponentLockedSkin extends SparkSkin implements IStateClient2
   {
      private var _1299216927backgroundPrint:BriskImageDynaLib;
      
      private var _1277980811bottomStickerComponent:Group;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:LargeDetailComponent;
      
      public function LargeDetailComponentLockedSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
            if(!(_loc2_ && _loc1_))
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
                  this.height = 250;
                  if(_loc1_)
                  {
                  }
               }
               addr57:
               this.currentState = "up";
               if(_loc1_)
               {
                  this.addEventListener("creationComplete",this.___LargeDetailComponentLockedSkin_SparkSkin1_creationComplete);
                  if(!(_loc2_ && _loc1_))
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
                     addr74:
                  }
               }
            }
            return;
         }
         this.mxmlContent = [this._LargeDetailComponentLockedSkin_Group1_c()];
         if(_loc1_)
         {
            §§goto(addr57);
         }
         §§goto(addr74);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && Boolean(this)))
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
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            TweenMax.to(this.image,0,{
               "colorMatrixFilter":{"saturation":0},
               "colorTransform":{
                  "tint":14473659,
                  "tintAmount":0.74
               }
            });
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.commitProperties();
            if(_loc1_)
            {
               if(this.bottomStickerComponent)
               {
                  if(_loc1_ || Boolean(this))
                  {
                     if(this.hostComponent.showBottomSticker)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     else
                     {
                        this.bottomStickerComponent.includeInLayout = false;
                        if(!_loc2_)
                        {
                           this.bottomStickerComponent.visible = false;
                        }
                     }
                  }
               }
               §§goto(addr82);
            }
            §§goto(addr65);
         }
         this.bottomStickerComponent.includeInLayout = true;
         if(_loc1_ || _loc2_)
         {
            addr65:
            this.bottomStickerComponent.visible = true;
            if(_loc2_)
            {
            }
            §§goto(addr82);
         }
         addr82:
      }
      
      private function _LargeDetailComponentLockedSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               addr79:
               _loc1_.document = this;
            }
            _loc1_.mxmlContent = [this._LargeDetailComponentLockedSkin_Group2_i(),this._LargeDetailComponentLockedSkin_BriskImageDynaLib1_i(),this._LargeDetailComponentLockedSkin_BriskImageDynaLib2_i(),this._LargeDetailComponentLockedSkin_BriskImageDynaLib3_c(),this._LargeDetailComponentLockedSkin_BriskMCDynaLib1_c()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr79);
         }
         return _loc1_;
      }
      
      private function _LargeDetailComponentLockedSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.bottom = -15;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._LargeDetailComponentLockedSkin_StickyNoteComponent1_c()];
               if(!_loc3_)
               {
                  _loc1_.id = "bottomStickerComponent";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr81);
         }
         this.bottomStickerComponent = _loc1_;
         if(_loc2_)
         {
            BindingManager.executeBindings(this,"bottomStickerComponent",this.bottomStickerComponent);
         }
         addr81:
         return _loc1_;
      }
      
      private function _LargeDetailComponentLockedSkin_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc3_)
         {
            _loc1_.height = 85;
            if(_loc2_)
            {
               _loc1_.percentWidth = 90;
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               addr66:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                     addr76:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._LargeDetailComponentLockedSkin_Array5_c);
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr66);
         }
         §§goto(addr76);
      }
      
      private function _LargeDetailComponentLockedSkin_Array5_c() : Array
      {
         return [this._LargeDetailComponentLockedSkin_HGroup1_c()];
      }
      
      private function _LargeDetailComponentLockedSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.mxmlContent = [this._LargeDetailComponentLockedSkin_LocaLabel1_i()];
                        if(!_loc3_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_ || Boolean(_loc1_))
                              {
                              }
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr88);
         }
         _loc1_.document = this;
         addr88:
         return _loc1_;
      }
      
      private function _LargeDetailComponentLockedSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "largeDetailComponentSubtext";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "itemLabel";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  this.itemLabel = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
            }
            BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
         }
         return _loc1_;
      }
      
      private function _LargeDetailComponentLockedSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.top = 6;
                  if(!_loc2_)
                  {
                     _loc1_.dynaBmpSourceName = "architect_locked_big";
                     if(!_loc2_)
                     {
                        _loc1_.id = "backgroundPrint";
                        if(_loc3_)
                        {
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                     §§goto(addr84);
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr84);
         }
         BindingManager.executeBindings(this,"backgroundPrint",this.backgroundPrint);
         addr84:
         this.backgroundPrint = _loc1_;
         if(_loc3_ || _loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _LargeDetailComponentLockedSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.verticalCenter = -12;
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
               }
               addr47:
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     addr64:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     addr74:
                     BindingManager.executeBindings(this,"image",this.image);
                  }
               }
               this.image = _loc1_;
               if(!_loc2_)
               {
                  §§goto(addr74);
               }
            }
            _loc1_.id = "image";
            if(_loc3_)
            {
               §§goto(addr47);
            }
            §§goto(addr64);
         }
         return _loc1_;
      }
      
      private function _LargeDetailComponentLockedSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.verticalCenter = -12;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalCenter = -2;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.dynaBmpSourceName = "architect_icon_blocked";
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr82);
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _LargeDetailComponentLockedSkin_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.top = 0;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr86);
               }
            }
         }
         _loc1_.dynaMCSourceName = "stickytape_top";
         if(!(_loc3_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr86:
         return _loc1_;
      }
      
      public function ___LargeDetailComponentLockedSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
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
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1299216927backgroundPrint = param1;
                  if(_loc4_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundPrint",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr65);
            }
         }
         addr73:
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
               if(_loc3_ || _loc3_)
               {
                  this._1277980811bottomStickerComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomStickerComponent",_loc2_,param1));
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
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._100313435image = param1;
         if(_loc3_ || Boolean(param1))
         {
            §§goto(addr53);
         }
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
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._2135689121itemLabel = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : LargeDetailComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:LargeDetailComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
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

