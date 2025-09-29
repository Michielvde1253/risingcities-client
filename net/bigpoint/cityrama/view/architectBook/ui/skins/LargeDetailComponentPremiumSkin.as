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
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class LargeDetailComponentPremiumSkin extends SparkSkin implements IStateClient2
   {
      private var _1299216927backgroundPrint:BriskImageDynaLib;
      
      private var _1277980811bottomStickerComponent:Group;
      
      private var _399321045checkmark:BriskImageDynaLib;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var _369455047permissionFeatureButton:DynamicImageButton;
      
      private var _1438451992permissionIcon:BriskImageDynaLib;
      
      private var _478644083sizeLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:LargeDetailComponent;
      
      public function LargeDetailComponentPremiumSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(!(_loc2_ && Boolean(this)))
               {
                  this.height = 250;
                  if(_loc1_)
                  {
                     this.mxmlContent = [this._LargeDetailComponentPremiumSkin_Group1_c()];
                     if(_loc2_)
                     {
                     }
                     §§goto(addr109);
                  }
                  this.currentState = "up";
                  if(_loc2_)
                  {
                  }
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
            §§goto(addr64);
         }
         this.addEventListener("creationComplete",this.___LargeDetailComponentPremiumSkin_SparkSkin1_creationComplete);
         if(_loc1_)
         {
            addr64:
            §§goto(addr109);
         }
         addr109:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
         }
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
         if(!_loc2_)
         {
            TweenMax.to(this.image,0,{"glowFilter":{
               "color":15984814,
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
                  if(!_loc1_)
                  {
                     if(this.hostComponent.showBottomSticker)
                     {
                        if(_loc2_)
                        {
                           this.bottomStickerComponent.includeInLayout = true;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     else
                     {
                        this.bottomStickerComponent.includeInLayout = false;
                        if(_loc1_ && _loc2_)
                        {
                        }
                     }
                  }
                  addr67:
               }
               §§goto(addr83);
            }
            this.bottomStickerComponent.visible = false;
            §§goto(addr83);
         }
         this.bottomStickerComponent.visible = true;
         if(!(_loc1_ && Boolean(this)))
         {
            §§goto(addr67);
         }
         addr83:
      }
      
      private function _LargeDetailComponentPremiumSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._LargeDetailComponentPremiumSkin_Group2_i(),this._LargeDetailComponentPremiumSkin_BriskImageDynaLib3_i(),this._LargeDetailComponentPremiumSkin_BriskImageDynaLib4_i(),this._LargeDetailComponentPremiumSkin_LocaLabel2_i(),this._LargeDetailComponentPremiumSkin_BriskMCDynaLib1_c()];
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr74);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr74);
            }
         }
         addr74:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _LargeDetailComponentPremiumSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.bottom = -15;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._LargeDetailComponentPremiumSkin_StickyNoteComponent1_c()];
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr80);
            }
            §§goto(addr53);
         }
         _loc1_.id = "bottomStickerComponent";
         if(!_loc3_)
         {
            addr53:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr80);
               }
            }
            this.bottomStickerComponent = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr80);
         }
         addr80:
         BindingManager.executeBindings(this,"bottomStickerComponent",this.bottomStickerComponent);
         return _loc1_;
      }
      
      private function _LargeDetailComponentPremiumSkin_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc3_)
         {
            _loc1_.height = 85;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 90;
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._LargeDetailComponentPremiumSkin_Array5_c);
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr71:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr71);
               }
            }
         }
         return _loc1_;
      }
      
      private function _LargeDetailComponentPremiumSkin_Array5_c() : Array
      {
         return [this._LargeDetailComponentPremiumSkin_DynamicImageButton1_i(),this._LargeDetailComponentPremiumSkin_HGroup1_c()];
      }
      
      private function _LargeDetailComponentPremiumSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc3_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc2_)
            {
            }
            §§goto(addr56);
         }
         _loc1_.left = 0;
         if(!_loc3_)
         {
            _loc1_.top = -5;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "permissionFeatureButton";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr83);
            }
         }
         addr56:
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               addr83:
               BindingManager.executeBindings(this,"permissionFeatureButton",this.permissionFeatureButton);
            }
            §§goto(addr89);
         }
         this.permissionFeatureButton = _loc1_;
         if(_loc2_)
         {
            §§goto(addr83);
         }
         addr89:
         return _loc1_;
      }
      
      private function _LargeDetailComponentPremiumSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.maxWidth = 170;
            if(_loc3_ || _loc3_)
            {
               _loc1_.gap = 0;
               if(_loc3_)
               {
               }
               addr85:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr90:
                     _loc1_.document = this;
                  }
               }
               §§goto(addr93);
            }
            _loc1_.verticalCenter = 0;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr93);
         }
         _loc1_.horizontalCenter = 0;
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._LargeDetailComponentPremiumSkin_BriskImageDynaLib1_i(),this._LargeDetailComponentPremiumSkin_LocaLabel1_i(),this._LargeDetailComponentPremiumSkin_BriskImageDynaLib2_i()];
               if(_loc2_ && Boolean(this))
               {
               }
               addr93:
               return _loc1_;
            }
            §§goto(addr85);
         }
         §§goto(addr90);
      }
      
      private function _LargeDetailComponentPremiumSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "permission_icon";
               if(!_loc3_)
               {
                  _loc1_.id = "permissionIcon";
                  if(_loc2_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
                  this.permissionIcon = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
            }
            BindingManager.executeBindings(this,"permissionIcon",this.permissionIcon);
         }
         return _loc1_;
      }
      
      private function _LargeDetailComponentPremiumSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.maxWidth = 75;
            if(_loc2_ || _loc3_)
            {
               _loc1_.styleName = "largeDetailComponentSubtextBig";
               if(_loc2_)
               {
                  _loc1_.id = "itemLabel";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr73:
                  this.itemLabel = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr84);
               }
               BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
               §§goto(addr84);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            addr84:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _LargeDetailComponentPremiumSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "checkmark_green";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.id = "checkmark";
                  if(_loc2_)
                  {
                  }
               }
               addr62:
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
                  addr79:
                  this.checkmark = _loc1_;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               BindingManager.executeBindings(this,"checkmark",this.checkmark);
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr62);
            }
         }
         §§goto(addr79);
      }
      
      private function _LargeDetailComponentPremiumSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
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
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.top = 6;
                  if(_loc3_)
                  {
                  }
                  addr62:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                        §§goto(addr89);
                     }
                  }
               }
               addr57:
               _loc1_.id = "backgroundPrint";
               if(_loc3_)
               {
                  §§goto(addr62);
               }
            }
            this.backgroundPrint = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr89);
            }
            addr89:
            BindingManager.executeBindings(this,"backgroundPrint",this.backgroundPrint);
            return _loc1_;
         }
         _loc1_.dynaBmpSourceName = "architect_goldprint_big";
         if(_loc3_)
         {
            §§goto(addr57);
         }
         §§goto(addr62);
      }
      
      private function _LargeDetailComponentPremiumSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.verticalCenter = -12;
            if(_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.id = "image";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr64);
                  }
               }
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr64);
            }
         }
         BindingManager.executeBindings(this,"image",this.image);
         addr64:
         this.image = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _LargeDetailComponentPremiumSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.maxWidth = 60;
            if(!_loc2_)
            {
               _loc1_.styleName = "fieldInfoSubHeader2";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                     _loc1_.top = 176;
                     if(!_loc2_)
                     {
                        _loc1_.text = "3x3";
                        if(!(_loc2_ && _loc3_))
                        {
                           _loc1_.id = "sizeLabel";
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
               }
               §§goto(addr89);
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               addr84:
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr89);
            }
            §§goto(addr94);
         }
         addr89:
         this.sizeLabel = _loc1_;
         if(!_loc2_)
         {
            addr94:
            BindingManager.executeBindings(this,"sizeLabel",this.sizeLabel);
         }
         return _loc1_;
      }
      
      private function _LargeDetailComponentPremiumSkin_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.top = 0;
         if(!_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
            }
            §§goto(addr64);
         }
         _loc1_.dynaMCSourceName = "stickytape_top";
         if(_loc3_)
         {
            addr64:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr69);
               }
            }
            §§goto(addr69);
         }
         addr69:
         _loc1_.document = this;
         return _loc1_;
      }
      
      public function ___LargeDetailComponentPremiumSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1299216927backgroundPrint = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundPrint",_loc2_,param1));
         addr63:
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
               if(_loc3_ || Boolean(param1))
               {
                  this._1277980811bottomStickerComponent = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomStickerComponent",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get checkmark() : BriskImageDynaLib
      {
         return this._399321045checkmark;
      }
      
      public function set checkmark(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._399321045checkmark;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"checkmark",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._399321045checkmark = param1;
         if(_loc3_ || Boolean(_loc2_))
         {
            §§goto(addr48);
         }
         addr67:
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
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._100313435image = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     §§goto(addr65);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get itemLabel() : LocaLabel
      {
         return this._2135689121itemLabel;
      }
      
      public function set itemLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2135689121itemLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._2135689121itemLabel = param1;
                  if(!(_loc3_ && _loc3_))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get permissionFeatureButton() : DynamicImageButton
      {
         return this._369455047permissionFeatureButton;
      }
      
      public function set permissionFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._369455047permissionFeatureButton;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._369455047permissionFeatureButton = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"permissionFeatureButton",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get permissionIcon() : BriskImageDynaLib
      {
         return this._1438451992permissionIcon;
      }
      
      public function set permissionIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1438451992permissionIcon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1438451992permissionIcon = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"permissionIcon",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get sizeLabel() : LocaLabel
      {
         return this._478644083sizeLabel;
      }
      
      public function set sizeLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._478644083sizeLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._478644083sizeLabel = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sizeLabel",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : LargeDetailComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:LargeDetailComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._213507019hostComponent = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§goto(addr65);
               }
            }
         }
         addr73:
      }
   }
}

