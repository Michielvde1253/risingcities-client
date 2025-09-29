package net.bigpoint.cityrama.view.architectBook.ui.skins
{
   import com.greensock.TweenMax;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.architectBook.ui.components.LargeDetailComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class LargeDetailComponentPermissionAvailableSkin extends SparkSkin implements IStateClient2
   {
      private var _1229015684amountLabel:LocaLabel;
      
      private var _1299216927backgroundPrint:BriskImageDynaLib;
      
      private var _1277980811bottomStickerComponent:Group;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var _1438451992permissionIcon:BriskImageDynaLib;
      
      private var _478644083sizeLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:LargeDetailComponent;
      
      public function LargeDetailComponentPermissionAvailableSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!(_loc1_ && _loc2_))
            {
               mx_internal::_document = this;
               if(!(_loc1_ && Boolean(this)))
               {
                  this.height = 250;
                  if(_loc2_ || _loc2_)
                  {
                     this.mxmlContent = [this._LargeDetailComponentPermissionAvailableSkin_Group1_c()];
                     if(_loc1_ && _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr178);
            }
            this.currentState = "normal";
            if(_loc2_)
            {
            }
            §§goto(addr178);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         }),new State({
            "name":"construct",
            "overrides":[new SetProperty().initializeFromObject({
               "target":"permissionIcon",
               "name":"dynaBmpSourceName",
               "value":"permission_icon"
            }),new SetProperty().initializeFromObject({
               "target":"backgroundPrint",
               "name":"dynaBmpSourceName",
               "value":"architect_blueprint_big"
            })]
         }),new State({
            "name":"instant",
            "overrides":[new SetProperty().initializeFromObject({
               "target":"permissionIcon",
               "name":"dynaBmpSourceName",
               "value":"permission_icon_constructed"
            }),new SetProperty().initializeFromObject({
               "target":"backgroundPrint",
               "name":"dynaBmpSourceName",
               "value":"architect_blueprint_big"
            })]
         }),new State({
            "name":"instantPremium",
            "overrides":[new SetProperty().initializeFromObject({
               "target":"permissionIcon",
               "name":"dynaBmpSourceName",
               "value":"permission_icon_constructed"
            }),new SetProperty().initializeFromObject({
               "target":"backgroundPrint",
               "name":"dynaBmpSourceName",
               "value":"architect_goldprint_big"
            })]
         })];
         addr178:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                     return;
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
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
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.commitProperties();
            if(_loc2_ || _loc1_)
            {
               if(this.bottomStickerComponent)
               {
                  if(_loc2_ || _loc2_)
                  {
                     if(this.hostComponent.showBottomSticker)
                     {
                        if(!_loc1_)
                        {
                           this.bottomStickerComponent.includeInLayout = true;
                           if(!(_loc1_ && Boolean(this)))
                           {
                              this.bottomStickerComponent.visible = true;
                              if(_loc2_ || Boolean(this))
                              {
                              }
                           }
                        }
                     }
                     else
                     {
                        this.bottomStickerComponent.includeInLayout = false;
                        if(_loc1_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr98);
         }
         this.bottomStickerComponent.visible = false;
         addr98:
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super.setCurrentState(param1,param2);
            if(_loc3_)
            {
               if(param1 == "instantPremium")
               {
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               else
               {
                  TweenMax.to(this.image,0,{"glowFilter":{
                     "color":11462643,
                     "alpha":1,
                     "blurX":2,
                     "blurY":2,
                     "strength":20
                  }});
               }
               §§goto(addr89);
            }
         }
         TweenMax.to(this.image,0,{"glowFilter":{
            "color":15984814,
            "alpha":1,
            "blurX":2,
            "blurY":2,
            "strength":20
         }});
         if(_loc3_ || Boolean(param1))
         {
         }
         addr89:
      }
      
      private function _LargeDetailComponentPermissionAvailableSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc2_)
               {
               }
            }
            §§goto(addr77);
         }
         _loc1_.mxmlContent = [this._LargeDetailComponentPermissionAvailableSkin_Group2_i(),this._LargeDetailComponentPermissionAvailableSkin_BriskImageDynaLib2_i(),this._LargeDetailComponentPermissionAvailableSkin_BriskImageDynaLib3_i(),this._LargeDetailComponentPermissionAvailableSkin_LocaLabel3_i(),this._LargeDetailComponentPermissionAvailableSkin_BriskMCDynaLib1_c()];
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _LargeDetailComponentPermissionAvailableSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.bottom = -15;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._LargeDetailComponentPermissionAvailableSkin_StickyNoteComponent1_c()];
               if(_loc3_ || _loc3_)
               {
                  _loc1_.id = "bottomStickerComponent";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                        addr81:
                        BindingManager.executeBindings(this,"bottomStickerComponent",this.bottomStickerComponent);
                        §§goto(addr87);
                     }
                  }
               }
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            addr87:
            return _loc1_;
         }
         this.bottomStickerComponent = _loc1_;
         if(_loc3_ || Boolean(this))
         {
         }
         §§goto(addr81);
      }
      
      private function _LargeDetailComponentPermissionAvailableSkin_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.height = 85;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr75);
         }
         _loc1_.percentWidth = 90;
         if(!_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
               _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._LargeDetailComponentPermissionAvailableSkin_Array5_c);
               if(_loc3_)
               {
               }
               §§goto(addr75);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr75:
         return _loc1_;
      }
      
      private function _LargeDetailComponentPermissionAvailableSkin_Array5_c() : Array
      {
         return [this._LargeDetailComponentPermissionAvailableSkin_VGroup1_c()];
      }
      
      private function _LargeDetailComponentPermissionAvailableSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
            }
            §§goto(addr53);
         }
         _loc1_.gap = 0;
         if(_loc2_ || Boolean(this))
         {
            addr53:
            _loc1_.horizontalAlign = "center";
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._LargeDetailComponentPermissionAvailableSkin_LocaLabel1_i(),this._LargeDetailComponentPermissionAvailableSkin_HGroup1_c()];
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr75);
               }
            }
            _loc1_.document = this;
            §§goto(addr75);
         }
         addr75:
         return _loc1_;
      }
      
      private function _LargeDetailComponentPermissionAvailableSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.maxWidth = 180;
            if(!_loc3_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr83);
            }
            _loc1_.styleName = "elevenDarkCenter";
            if(_loc2_)
            {
               _loc1_.id = "itemLabel";
               if(_loc2_)
               {
               }
               §§goto(addr83);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr83);
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc3_))
         {
            addr78:
            this.itemLabel = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr83);
         }
         addr83:
         BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
         return _loc1_;
      }
      
      private function _LargeDetailComponentPermissionAvailableSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.gap = 0;
               if(_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr91);
            }
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.mxmlContent = [this._LargeDetailComponentPermissionAvailableSkin_LocaLabel2_i(),this._LargeDetailComponentPermissionAvailableSkin_BriskImageDynaLib1_i()];
               if(_loc3_ || Boolean(this))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr91);
         }
         _loc1_.document = this;
         addr91:
         return _loc1_;
      }
      
      private function _LargeDetailComponentPermissionAvailableSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.maxWidth = 75;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.styleName = "largeDetailComponentSubtextBig";
               if(!_loc2_)
               {
                  _loc1_.id = "amountLabel";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr80);
               }
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr74);
                  }
               }
            }
         }
         this.amountLabel = _loc1_;
         if(!_loc2_)
         {
            addr74:
            BindingManager.executeBindings(this,"amountLabel",this.amountLabel);
            §§goto(addr80);
         }
         addr80:
         return _loc1_;
      }
      
      private function _LargeDetailComponentPermissionAvailableSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc3_)
            {
            }
            §§goto(addr59);
         }
         _loc1_.id = "permissionIcon";
         if(!(_loc2_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr59);
               }
            }
            §§goto(addr64);
         }
         addr59:
         _loc1_.document = this;
         if(_loc3_)
         {
            addr64:
            this.permissionIcon = _loc1_;
            if(!(_loc2_ && _loc2_))
            {
               BindingManager.executeBindings(this,"permissionIcon",this.permissionIcon);
            }
         }
         return _loc1_;
      }
      
      private function _LargeDetailComponentPermissionAvailableSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr104);
            }
         }
         _loc1_.top = 6;
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "architect_blueprint_big";
            if(!_loc2_)
            {
               _loc1_.id = "backgroundPrint";
               if(!(_loc2_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr104);
                  }
                  addr94:
                  this.backgroundPrint = _loc1_;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§goto(addr104);
                  }
               }
            }
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr94);
            }
            §§goto(addr104);
         }
         addr104:
         BindingManager.executeBindings(this,"backgroundPrint",this.backgroundPrint);
         return _loc1_;
      }
      
      private function _LargeDetailComponentPermissionAvailableSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.verticalCenter = -12;
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc3_)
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
                  }
                  §§goto(addr74);
               }
               addr68:
               BindingManager.executeBindings(this,"image",this.image);
               §§goto(addr74);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         this.image = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr68);
         }
         addr74:
         return _loc1_;
      }
      
      private function _LargeDetailComponentPermissionAvailableSkin_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.maxWidth = 60;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.styleName = "fieldInfoSubHeader2";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr114);
            }
            §§goto(addr109);
         }
         _loc1_.top = 176;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.right = 20;
            if(_loc2_ && _loc3_)
            {
            }
            addr99:
            _loc1_.document = this;
            if(_loc3_ || _loc2_)
            {
               addr109:
               this.sizeLabel = _loc1_;
               if(_loc3_)
               {
               }
            }
            §§goto(addr114);
         }
         _loc1_.text = "3x3";
         if(_loc3_)
         {
            _loc1_.id = "sizeLabel";
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr114);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr99);
            }
            addr114:
            BindingManager.executeBindings(this,"sizeLabel",this.sizeLabel);
            return _loc1_;
         }
         §§goto(addr109);
      }
      
      private function _LargeDetailComponentPermissionAvailableSkin_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
            }
            §§goto(addr73);
         }
         _loc1_.top = 0;
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         addr73:
         _loc1_.document = this;
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get amountLabel() : LocaLabel
      {
         return this._1229015684amountLabel;
      }
      
      public function set amountLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1229015684amountLabel;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1229015684amountLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"amountLabel",_loc2_,param1));
            }
         }
         addr63:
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
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundPrint",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._1299216927backgroundPrint = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr73:
            return;
         }
         §§goto(addr65);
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomStickerComponent",_loc2_,param1));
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._100313435image = param1;
                  if(_loc3_ && Boolean(param1))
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
            if(!_loc3_)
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._2135689121itemLabel = param1;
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
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
         addr50:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1438451992permissionIcon = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"permissionIcon",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get sizeLabel() : LocaLabel
      {
         return this._478644083sizeLabel;
      }
      
      public function set sizeLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._478644083sizeLabel;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._478644083sizeLabel = param1;
                  if(_loc4_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sizeLabel",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     §§goto(addr60);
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
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this._213507019hostComponent = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr62:
      }
   }
}

