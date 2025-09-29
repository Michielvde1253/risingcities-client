package net.bigpoint.cityrama.view.architectBook.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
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
   
   public class LargeDetailComponentGoodSkin extends SparkSkin implements IStateClient2
   {
      private var _1299216927backgroundPrint:BriskImageDynaLib;
      
      private var _1277980811bottomStickerComponent:Group;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:LargeDetailComponent;
      
      public function LargeDetailComponentGoodSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(!(_loc1_ && _loc1_))
               {
                  this.height = 250;
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
               this.mxmlContent = [this._LargeDetailComponentGoodSkin_Group1_c()];
               if(!(_loc1_ && _loc1_))
               {
                  this.currentState = "up";
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
            }
            §§goto(addr118);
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
         addr118:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc3_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && _loc2_)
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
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
                  if(!(_loc2_ && _loc2_))
                  {
                     if(this.hostComponent.showBottomSticker)
                     {
                        if(!_loc1_)
                        {
                           addr83:
                           this.bottomStickerComponent.visible = false;
                        }
                     }
                     else
                     {
                        this.bottomStickerComponent.includeInLayout = false;
                        if(!_loc2_)
                        {
                           §§goto(addr83);
                        }
                     }
                  }
                  addr65:
                  this.bottomStickerComponent.visible = true;
                  if(_loc1_ || _loc1_)
                  {
                     addr76:
                  }
               }
            }
            this.bottomStickerComponent.includeInLayout = true;
            if(_loc1_ || _loc2_)
            {
               §§goto(addr65);
            }
            §§goto(addr76);
         }
      }
      
      private function _LargeDetailComponentGoodSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._LargeDetailComponentGoodSkin_Group2_i(),this._LargeDetailComponentGoodSkin_BriskImageDynaLib2_i(),this._LargeDetailComponentGoodSkin_BriskImageDynaLib3_i(),this._LargeDetailComponentGoodSkin_BriskMCDynaLib1_c()];
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _LargeDetailComponentGoodSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.bottom = -15;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._LargeDetailComponentGoodSkin_StickyNoteComponent1_c()];
               if(!_loc3_)
               {
                  _loc1_.id = "bottomStickerComponent";
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  addr85:
                  BindingManager.executeBindings(this,"bottomStickerComponent",this.bottomStickerComponent);
               }
               §§goto(addr91);
            }
         }
         this.bottomStickerComponent = _loc1_;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr85);
         }
         addr91:
         return _loc1_;
      }
      
      private function _LargeDetailComponentGoodSkin_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.height = 85;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.percentWidth = 90;
               if(!_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._LargeDetailComponentGoodSkin_Array5_c);
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr71:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr71);
               }
            }
         }
         return _loc1_;
      }
      
      private function _LargeDetailComponentGoodSkin_Array5_c() : Array
      {
         return [this._LargeDetailComponentGoodSkin_HGroup1_c()];
      }
      
      private function _LargeDetailComponentGoodSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.horizontalAlign = "right";
               if(_loc2_ && _loc2_)
               {
               }
            }
            _loc1_.mxmlContent = [this._LargeDetailComponentGoodSkin_Group3_c(),this._LargeDetailComponentGoodSkin_LocaLabel1_i(),this._LargeDetailComponentGoodSkin_Group4_c()];
            if(_loc3_)
            {
            }
            §§goto(addr98);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr98:
         return _loc1_;
      }
      
      private function _LargeDetailComponentGoodSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 10;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr49);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.document = this;
            }
         }
         addr49:
         return _loc1_;
      }
      
      private function _LargeDetailComponentGoodSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.maxWidth = 170;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.styleName = "largeDetailComponentSubtext";
               if(_loc3_ || _loc3_)
               {
               }
               addr62:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     addr94:
                     BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
                  }
                  §§goto(addr100);
               }
            }
            this.itemLabel = _loc1_;
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr94);
            }
            addr100:
            return _loc1_;
         }
         _loc1_.id = "itemLabel";
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr62);
         }
         §§goto(addr94);
      }
      
      private function _LargeDetailComponentGoodSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._LargeDetailComponentGoodSkin_BriskImageDynaLib1_c()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _LargeDetailComponentGoodSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "checkmark_green";
               if(_loc2_)
               {
                  _loc1_.right = 10;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               §§goto(addr71);
            }
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _LargeDetailComponentGoodSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
               }
               §§goto(addr83);
            }
            §§goto(addr61);
         }
         _loc1_.top = 6;
         if(!_loc3_)
         {
            _loc1_.dynaBmpSourceName = "goods_bg_big";
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.id = "backgroundPrint";
         if(!(_loc3_ && _loc2_))
         {
            addr61:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr66:
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr93);
               }
            }
            addr83:
            this.backgroundPrint = _loc1_;
            if(_loc2_ || _loc2_)
            {
               addr93:
               BindingManager.executeBindings(this,"backgroundPrint",this.backgroundPrint);
            }
            return _loc1_;
         }
         §§goto(addr66);
      }
      
      private function _LargeDetailComponentGoodSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.verticalCenter = -12;
            if(_loc2_ || _loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.id = "image";
                  if(_loc2_)
                  {
                  }
                  addr56:
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr83:
                  BindingManager.executeBindings(this,"image",this.image);
               }
               addr73:
               this.image = _loc1_;
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr83);
               }
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
            }
            §§goto(addr56);
         }
         §§goto(addr73);
      }
      
      private function _LargeDetailComponentGoodSkin_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.top = 0;
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                     _loc1_.dynaMCSourceName = "stickytape_top";
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr64:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr64);
               }
            }
         }
         return _loc1_;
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1299216927backgroundPrint = param1;
                  if(_loc3_)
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
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundPrint",_loc2_,param1));
         addr51:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1277980811bottomStickerComponent = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomStickerComponent",_loc2_,param1));
         addr68:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._100313435image = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               §§goto(addr64);
            }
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._2135689121itemLabel = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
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
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
         addr67:
      }
   }
}

