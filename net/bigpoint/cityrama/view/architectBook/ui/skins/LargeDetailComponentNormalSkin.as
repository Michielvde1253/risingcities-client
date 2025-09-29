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
   
   public class LargeDetailComponentNormalSkin extends SparkSkin implements IStateClient2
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
      
      public function LargeDetailComponentNormalSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr134);
         }
         mx_internal::_document = this;
         if(_loc1_)
         {
            this.height = 250;
            if(_loc1_ || _loc2_)
            {
               this.mxmlContent = [this._LargeDetailComponentNormalSkin_Group1_c()];
               if(_loc2_ && Boolean(this))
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
            §§goto(addr89);
         }
         this.currentState = "up";
         if(_loc1_ || Boolean(this))
         {
            this.addEventListener("creationComplete",this.___LargeDetailComponentNormalSkin_SparkSkin1_creationComplete);
            if(_loc1_ || _loc2_)
            {
               addr89:
               §§goto(addr134);
            }
         }
         addr134:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr37);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_)
            {
               addr37:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.commitProperties();
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr52);
         }
         if(this.bottomStickerComponent)
         {
            if(_loc1_ || Boolean(this))
            {
               if(this.hostComponent.showBottomSticker)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr52);
                  }
                  §§goto(addr63);
               }
               else
               {
                  this.bottomStickerComponent.includeInLayout = false;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            this.bottomStickerComponent.visible = false;
         }
         addr52:
         this.bottomStickerComponent.includeInLayout = true;
         if(!(_loc2_ && _loc1_))
         {
            addr63:
            this.bottomStickerComponent.visible = true;
            if(_loc2_ && Boolean(this))
            {
            }
         }
      }
      
      private function _LargeDetailComponentNormalSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               §§goto(addr68);
            }
         }
         _loc1_.mxmlContent = [this._LargeDetailComponentNormalSkin_Group2_i(),this._LargeDetailComponentNormalSkin_BriskImageDynaLib3_i(),this._LargeDetailComponentNormalSkin_BriskImageDynaLib4_i(),this._LargeDetailComponentNormalSkin_LocaLabel2_i(),this._LargeDetailComponentNormalSkin_BriskMCDynaLib1_c()];
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr68);
         }
         addr68:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _LargeDetailComponentNormalSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.bottom = -15;
            if(_loc2_)
            {
            }
            §§goto(addr54);
         }
         _loc1_.mxmlContent = [this._LargeDetailComponentNormalSkin_StickyNoteComponent1_c()];
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.id = "bottomStickerComponent";
            if(_loc3_ || _loc2_)
            {
               addr54:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr66:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr87);
                  }
                  §§goto(addr81);
               }
               this.bottomStickerComponent = _loc1_;
               if(_loc3_ || _loc2_)
               {
                  addr81:
                  BindingManager.executeBindings(this,"bottomStickerComponent",this.bottomStickerComponent);
               }
               §§goto(addr87);
            }
            addr87:
            return _loc1_;
         }
         §§goto(addr66);
      }
      
      private function _LargeDetailComponentNormalSkin_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc2_)
         {
            _loc1_.height = 85;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 90;
               if(_loc3_)
               {
               }
               addr72:
               _loc1_.document = this;
               §§goto(addr75);
            }
            addr54:
            _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._LargeDetailComponentNormalSkin_Array5_c);
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               addr75:
               return _loc1_;
            }
            §§goto(addr72);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr54);
         }
         §§goto(addr72);
      }
      
      private function _LargeDetailComponentNormalSkin_Array5_c() : Array
      {
         return [this._LargeDetailComponentNormalSkin_DynamicImageButton1_i(),this._LargeDetailComponentNormalSkin_HGroup1_c()];
      }
      
      private function _LargeDetailComponentNormalSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "featureInfoButton";
            if(!_loc3_)
            {
               _loc1_.left = 0;
               if(_loc2_ || _loc3_)
               {
               }
               addr78:
               this.permissionFeatureButton = _loc1_;
               if(!_loc3_)
               {
                  addr83:
                  BindingManager.executeBindings(this,"permissionFeatureButton",this.permissionFeatureButton);
               }
            }
            return _loc1_;
         }
         _loc1_.top = -5;
         if(_loc2_)
         {
            _loc1_.id = "permissionFeatureButton";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
               §§goto(addr78);
            }
         }
         §§goto(addr83);
      }
      
      private function _LargeDetailComponentNormalSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.maxWidth = 170;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.gap = 0;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr100:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr108);
               }
            }
            §§goto(addr105);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_ || _loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.mxmlContent = [this._LargeDetailComponentNormalSkin_BriskImageDynaLib1_i(),this._LargeDetailComponentNormalSkin_LocaLabel1_i(),this._LargeDetailComponentNormalSkin_BriskImageDynaLib2_i()];
               if(!_loc2_)
               {
                  §§goto(addr100);
               }
            }
            addr105:
            _loc1_.document = this;
            addr108:
            return _loc1_;
         }
         §§goto(addr100);
      }
      
      private function _LargeDetailComponentNormalSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "permission_icon";
               if(!_loc3_)
               {
                  _loc1_.id = "permissionIcon";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            §§goto(addr89);
         }
         this.permissionIcon = _loc1_;
         if(_loc2_ || _loc3_)
         {
            BindingManager.executeBindings(this,"permissionIcon",this.permissionIcon);
         }
         addr89:
         return _loc1_;
      }
      
      private function _LargeDetailComponentNormalSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.maxWidth = 75;
            if(!_loc2_)
            {
               _loc1_.styleName = "largeDetailComponentSubtextBig";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.id = "itemLabel";
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr90);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               addr79:
               this.itemLabel = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr90);
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr79);
         }
         addr84:
         BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
         addr90:
         return _loc1_;
      }
      
      private function _LargeDetailComponentNormalSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "checkmark_green";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.id = "checkmark";
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr84);
         }
         this.checkmark = _loc1_;
         if(_loc3_)
         {
            §§goto(addr84);
         }
         addr84:
         BindingManager.executeBindings(this,"checkmark",this.checkmark);
         return _loc1_;
      }
      
      private function _LargeDetailComponentNormalSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.top = 6;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr71:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
               _loc1_.dynaBmpSourceName = "architect_blueprint_big";
               if(_loc2_)
               {
                  _loc1_.id = "backgroundPrint";
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr71);
                  }
               }
               addr103:
               BindingManager.executeBindings(this,"backgroundPrint",this.backgroundPrint);
            }
            this.backgroundPrint = _loc1_;
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr103);
            }
         }
         return _loc1_;
      }
      
      private function _LargeDetailComponentNormalSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.verticalCenter = -12;
            if(_loc2_)
            {
            }
            addr47:
            _loc1_.id = "image";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr74);
            }
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr74:
               this.image = _loc1_;
               if(_loc3_)
               {
                  addr79:
                  BindingManager.executeBindings(this,"image",this.image);
               }
               return _loc1_;
            }
            §§goto(addr79);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr47);
         }
         §§goto(addr79);
      }
      
      private function _LargeDetailComponentNormalSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.maxWidth = 60;
            if(!_loc3_)
            {
               _loc1_.styleName = "fieldInfoSubHeader2";
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr83);
               }
               addr51:
               _loc1_.id = "sizeLabel";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr73);
            }
            addr68:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr73:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                     addr78:
                     this.sizeLabel = _loc1_;
                     if(!_loc3_)
                     {
                        §§goto(addr83);
                     }
                  }
                  §§goto(addr83);
               }
               addr83:
               BindingManager.executeBindings(this,"sizeLabel",this.sizeLabel);
               return _loc1_;
            }
            §§goto(addr78);
         }
         _loc1_.top = 176;
         if(_loc2_)
         {
            _loc1_.text = "3x3";
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         §§goto(addr51);
      }
      
      private function _LargeDetailComponentNormalSkin_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.top = 0;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               addr74:
               _loc1_.document = this;
            }
            §§goto(addr77);
         }
         _loc1_.dynaMCSourceName = "stickytape_top";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            addr77:
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      public function ___LargeDetailComponentNormalSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundPrint",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1299216927backgroundPrint = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§goto(addr55);
               }
            }
         }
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1277980811bottomStickerComponent = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomStickerComponent",_loc2_,param1));
            }
         }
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
               if(_loc3_ || Boolean(this))
               {
                  this._399321045checkmark = param1;
                  if(!_loc4_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"checkmark",_loc2_,param1));
         addr62:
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
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._100313435image = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr60);
            }
         }
         addr68:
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
                  if(_loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
               }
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
      public function get permissionFeatureButton() : DynamicImageButton
      {
         return this._369455047permissionFeatureButton;
      }
      
      public function set permissionFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._369455047permissionFeatureButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._369455047permissionFeatureButton = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"permissionFeatureButton",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get permissionIcon() : BriskImageDynaLib
      {
         return this._1438451992permissionIcon;
      }
      
      public function set permissionIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1438451992permissionIcon;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr58:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"permissionIcon",_loc2_,param1));
                  }
               }
            }
            §§goto(addr77);
         }
         this._1438451992permissionIcon = param1;
         if(!(_loc4_ && _loc3_))
         {
            §§goto(addr58);
         }
         addr77:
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
               if(_loc3_)
               {
               }
               addr43:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sizeLabel",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._478644083sizeLabel = param1;
         if(_loc3_)
         {
            §§goto(addr43);
         }
         addr62:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr55);
                  }
               }
            }
         }
      }
   }
}

