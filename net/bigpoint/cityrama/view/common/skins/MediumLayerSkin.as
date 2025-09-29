package net.bigpoint.cityrama.view.common.skins
{
   import com.greensock.TweenMax;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MediumLayerWindow;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class MediumLayerSkin extends SparkSkin implements IStateClient2
   {
      private var _1332194002background:BriskImageDynaLib;
      
      private var _336564146characterImage:BriskImageDynaLib;
      
      private var _312699062closeButton:DynamicImageButton;
      
      private var _809612678contentGroup:Group;
      
      private var _2061493789sparkles:Group;
      
      private var _1893287094titleDisplay:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:MediumLayerWindow;
      
      public function MediumLayerSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr83);
            }
         }
         this.width = 456;
         if(!(_loc1_ && Boolean(this)))
         {
            this.height = 415;
            if(_loc1_)
            {
            }
            §§goto(addr83);
         }
         this.mxmlContent = [this._MediumLayerSkin_Group1_c()];
         if(_loc2_ || Boolean(this))
         {
            this.currentState = "normal";
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr90);
         }
         addr83:
         this.addEventListener("initialize",this.___MediumLayerSkin_SparkSkin1_initialize);
         if(_loc2_)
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
            addr90:
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr40);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc3_)
            {
               return;
            }
         }
         addr40:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      private function init() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:uint = 0;
         var _loc1_:uint = 9166836;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(getStyle("glowColor"))
            {
               if(_loc4_)
               {
               }
               TweenMax.to(this.background,1,{"glowFilter":{
                  "color":_loc2_,
                  "alpha":1,
                  "blurX":20,
                  "blurY":20,
                  "strength":1.8
               }});
               addr47:
               if(_loc4_ || Boolean(_loc1_))
               {
               }
               §§goto(addr81);
            }
            invalidateDisplayList();
            addr81:
            return;
         }
         _loc2_ = uint(getStyle("glowColor"));
         if(_loc3_)
         {
         }
         §§goto(addr47);
      }
      
      private function _MediumLayerSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._MediumLayerSkin_Group2_c()];
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr79:
         return _loc1_;
      }
      
      private function _MediumLayerSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 456;
            if(_loc3_ || _loc3_)
            {
               _loc1_.height = 412;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr83);
            }
         }
         _loc1_.bottom = 0;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._MediumLayerSkin_BriskImageDynaLib1_i(),this._MediumLayerSkin_Group3_i(),this._MediumLayerSkin_BlueBarComponent1_c(),this._MediumLayerSkin_DynamicImageButton1_i(),this._MediumLayerSkin_HGroup1_c(),this._MediumLayerSkin_Group4_c(),this._MediumLayerSkin_Group5_i()];
            if(!(_loc2_ && _loc2_))
            {
               addr83:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr88:
                     _loc1_.document = this;
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr88);
      }
      
      private function _MediumLayerSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "layer_medium_bg";
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc3_)
                  {
                     _loc1_.percentHeight = 100;
                     if(!(_loc3_ && _loc2_))
                     {
                        _loc1_.id = "background";
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr88);
                  }
                  §§goto(addr78);
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  addr78:
                  _loc1_.document = this;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr88);
         }
         BindingManager.executeBindings(this,"background",this.background);
         addr88:
         this.background = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _MediumLayerSkin_Group3_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.left = 25;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.right = 25;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.top = 62;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.bottom = 18;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr109);
               }
               §§goto(addr98);
            }
            §§goto(addr93);
         }
         _loc1_.id = "contentGroup";
         if(_loc2_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr93:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                     addr98:
                     this.contentGroup = _loc1_;
                     if(!_loc3_)
                     {
                        addr103:
                        BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
                     }
                  }
                  §§goto(addr109);
               }
               §§goto(addr103);
            }
            §§goto(addr98);
         }
         addr109:
         return _loc1_;
      }
      
      private function _MediumLayerSkin_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.height = 38;
               if(!_loc2_)
               {
                  _loc1_.top = 24;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.left = 40;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr77);
            }
         }
         _loc1_.right = 40;
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr77);
         }
         _loc1_.document = this;
         addr77:
         return _loc1_;
      }
      
      private function _MediumLayerSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "close";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.top = 10;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.right = 20;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.id = "closeButton";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     addr98:
                     BindingManager.executeBindings(this,"closeButton",this.closeButton);
                  }
               }
               addr88:
               this.closeButton = _loc1_;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr98);
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr88);
         }
         §§goto(addr98);
      }
      
      private function _MediumLayerSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr85);
               }
               _loc1_.height = 38;
               if(_loc2_)
               {
                  _loc1_.top = 24;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr85);
               }
               addr78:
               _loc1_.mxmlContent = [this._MediumLayerSkin_LocaLabel1_i()];
               if(_loc2_)
               {
               }
               §§goto(addr85);
            }
            _loc1_.document = this;
            §§goto(addr85);
         }
         _loc1_.left = 40;
         if(_loc2_)
         {
            _loc1_.right = 40;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr78);
            }
         }
         addr85:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _MediumLayerSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.text = "test";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.minWidth = 150;
               if(_loc2_)
               {
                  _loc1_.maxWidth = 370;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.maxDisplayedLines = 2;
                     if(_loc2_)
                     {
                        _loc1_.styleName = "headlineMediumLayer";
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  _loc1_.setStyle("verticalAlign","bottom");
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.id = "titleDisplay";
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr125);
         }
         this.titleDisplay = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"titleDisplay",this.titleDisplay);
         }
         addr125:
         return _loc1_;
      }
      
      private function _MediumLayerSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.top = -15;
            if(_loc3_ || _loc3_)
            {
               _loc1_.left = -50;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.width = 180;
                  if(_loc3_)
                  {
                     _loc1_.height = 420;
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.mxmlContent = [this._MediumLayerSkin_BriskImageDynaLib2_i()];
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr84);
               }
            }
         }
         _loc1_.document = this;
         addr84:
         return _loc1_;
      }
      
      private function _MediumLayerSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.id = "characterImage";
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               addr68:
               this.characterImage = _loc1_;
               if(_loc2_)
               {
                  BindingManager.executeBindings(this,"characterImage",this.characterImage);
               }
            }
            _loc1_.document = this;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr68);
            }
         }
         return _loc1_;
      }
      
      private function _MediumLayerSkin_Group5_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.top = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.left = 0;
               if(_loc3_)
               {
               }
            }
            §§goto(addr89);
         }
         _loc1_.bottom = 0;
         if(!_loc3_)
         {
            _loc1_.right = 0;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._MediumLayerSkin_BriskImageDynaLib3_c(),this._MediumLayerSkin_BriskImageDynaLib4_c(),this._MediumLayerSkin_BriskImageDynaLib5_c()];
               if(_loc2_)
               {
                  _loc1_.id = "sparkles";
                  if(_loc3_)
                  {
                  }
               }
               addr89:
               _loc1_.document = this;
               if(!(_loc3_ && _loc2_))
               {
                  addr99:
                  this.sparkles = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr110);
               }
               BindingManager.executeBindings(this,"sparkles",this.sparkles);
               §§goto(addr110);
            }
            addr110:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               §§goto(addr89);
            }
         }
         §§goto(addr99);
      }
      
      private function _MediumLayerSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "layer_medium_sparkle";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.top = -12;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.left = 60;
            if(!(_loc3_ && Boolean(this)))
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
         return _loc1_;
      }
      
      private function _MediumLayerSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "sparkle_single_small";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.bottom = -5;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr82);
               }
               addr69:
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr82);
            }
            _loc1_.document = this;
            §§goto(addr82);
         }
         _loc1_.left = 40;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr69);
         }
         addr82:
         return _loc1_;
      }
      
      private function _MediumLayerSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "layer_medium_sparkle";
               if(_loc3_)
               {
                  _loc1_.rotation = 180;
                  if(_loc3_)
                  {
                     _loc1_.bottom = -8;
                     if(_loc3_)
                     {
                        _loc1_.right = -10;
                        if(!_loc2_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_)
                              {
                              }
                           }
                        }
                     }
                  }
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      public function ___MediumLayerSkin_SparkSkin1_initialize(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.init();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get background() : BriskImageDynaLib
      {
         return this._1332194002background;
      }
      
      public function set background(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1332194002background;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1332194002background = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"background",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get characterImage() : BriskImageDynaLib
      {
         return this._336564146characterImage;
      }
      
      public function set characterImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._336564146characterImage;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._336564146characterImage = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr70:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"characterImage",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     §§goto(addr70);
                  }
               }
            }
         }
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
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._312699062closeButton = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"closeButton",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get contentGroup() : Group
      {
         return this._809612678contentGroup;
      }
      
      public function set contentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._809612678contentGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._809612678contentGroup = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get sparkles() : Group
      {
         return this._2061493789sparkles;
      }
      
      public function set sparkles(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2061493789sparkles;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sparkles",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._2061493789sparkles = param1;
         if(!_loc4_)
         {
            §§goto(addr53);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get titleDisplay() : LocaLabel
      {
         return this._1893287094titleDisplay;
      }
      
      public function set titleDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1893287094titleDisplay;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1893287094titleDisplay = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"titleDisplay",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : MediumLayerWindow
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:MediumLayerWindow) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr43:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     addr54:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._213507019hostComponent = param1;
         if(!_loc4_)
         {
            §§goto(addr43);
         }
         §§goto(addr54);
      }
   }
}

