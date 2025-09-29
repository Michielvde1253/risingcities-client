package net.bigpoint.cityrama.view.common.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import spark.components.Group;
   import spark.skins.SparkSkin;
   
   public class MiniLayerSkin extends SparkSkin implements IStateClient2
   {
      private var _230902789attentionSign:BriskImageDynaLib;
      
      private var _312699062closeButton:DynamicImageButton;
      
      private var _809612678contentGroup:Group;
      
      private var _104976386moveArea:Group;
      
      private var _2011710186sparkle:BriskImageDynaLib;
      
      private var _1893287094titleDisplay:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:MiniLayerWindow;
      
      public function MiniLayerSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_ || _loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_ && _loc1_)
               {
               }
               §§goto(addr119);
            }
            this.width = 540;
            if(_loc1_)
            {
               this.height = 313;
               if(_loc2_)
               {
               }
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
               addr67:
               §§goto(addr119);
            }
            this.mxmlContent = [this._MiniLayerSkin_Group1_c()];
            if(_loc2_)
            {
            }
            §§goto(addr119);
         }
         this.currentState = "normal";
         if(!_loc2_)
         {
            §§goto(addr67);
         }
         addr119:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && _loc3_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr61);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr61:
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
      
      private function _MiniLayerSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.width = 540;
            if(_loc2_)
            {
               _loc1_.height = 313;
               if(_loc3_)
               {
               }
            }
            _loc1_.mxmlContent = [this._MiniLayerSkin_BriskImageDynaLib1_c(),this._MiniLayerSkin_Group2_i(),this._MiniLayerSkin_BriskImageDynaLib2_i(),this._MiniLayerSkin_BriskImageDynaLib3_i(),this._MiniLayerSkin_DynamicImageButton1_i(),this._MiniLayerSkin_LocaLabel1_i(),this._MiniLayerSkin_Group3_i()];
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr77);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr77);
            }
         }
         addr77:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _MiniLayerSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layer_bg";
               if(!_loc3_)
               {
                  _loc1_.width = 540;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.height = 313;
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
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _MiniLayerSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.left = 25;
            if(!_loc3_)
            {
               _loc1_.right = 25;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.top = 55;
                  if(_loc2_)
                  {
                     _loc1_.bottom = 18;
                     if(_loc2_)
                     {
                     }
                     addr56:
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(this)))
                        {
                           _loc1_.document = this;
                           if(_loc2_ || Boolean(this))
                           {
                           }
                           addr93:
                           BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
                        }
                     }
                     this.contentGroup = _loc1_;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§goto(addr93);
                     }
                  }
               }
            }
            §§goto(addr99);
         }
         _loc1_.id = "contentGroup";
         if(!_loc3_)
         {
            §§goto(addr56);
         }
         addr99:
         return _loc1_;
      }
      
      private function _MiniLayerSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.top = 10;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.left = 54;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.dynaLibName = "gui_popups_miniLayer";
                  if(!_loc2_)
                  {
                     _loc1_.dynaBmpSourceName = "base_minilayer_icon_attention";
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr125);
                  }
                  addr77:
                  _loc1_.includeInLayout = true;
                  if(_loc3_ || _loc3_)
                  {
                     addr87:
                     _loc1_.id = "attentionSign";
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
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr119);
            }
            _loc1_.visible = true;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr77);
            }
            §§goto(addr87);
         }
         this.attentionSign = _loc1_;
         if(_loc3_ || Boolean(this))
         {
            addr119:
            BindingManager.executeBindings(this,"attentionSign",this.attentionSign);
            §§goto(addr125);
         }
         addr125:
         return _loc1_;
      }
      
      private function _MiniLayerSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaBmpSourceName = "sparkle";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaLibName = "gui_resources_icons";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.visible = true;
                  if(_loc2_)
                  {
                     _loc1_.top = -4;
                     if(_loc2_)
                     {
                        _loc1_.left = 38;
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                     §§goto(addr103);
                  }
                  _loc1_.includeInLayout = true;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr103);
               }
               BindingManager.executeBindings(this,"sparkle",this.sparkle);
               §§goto(addr103);
            }
         }
         _loc1_.id = "sparkle";
         if(_loc2_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr103);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr103);
         }
         addr103:
         this.sparkle = _loc1_;
         if(_loc3_ && Boolean(this))
         {
         }
         return _loc1_;
      }
      
      private function _MiniLayerSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_)
         {
            _loc1_.styleName = "close";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.top = 44;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.right = 25;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.id = "closeButton";
                     if(_loc3_ || _loc3_)
                     {
                     }
                     addr94:
                     BindingManager.executeBindings(this,"closeButton",this.closeButton);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  addr89:
                  this.closeButton = _loc1_;
                  if(!_loc2_)
                  {
                     §§goto(addr94);
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr89);
            }
            §§goto(addr94);
         }
         return _loc1_;
      }
      
      private function _MiniLayerSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "fontABlack";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.left = 77;
               if(_loc3_)
               {
                  _loc1_.top = 20;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr121);
               }
               §§goto(addr74);
            }
            _loc1_.setStyle("fontSize",13);
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.setStyle("color",16777215);
               if(_loc3_)
               {
                  addr74:
                  _loc1_.id = "titleDisplay";
                  if(_loc2_ && _loc3_)
                  {
                  }
                  this.titleDisplay = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr121);
               }
            }
            §§goto(addr121);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr121);
            }
            addr121:
            BindingManager.executeBindings(this,"titleDisplay",this.titleDisplay);
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _MiniLayerSkin_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.top = 5;
            if(_loc3_)
            {
               _loc1_.left = 44;
               if(_loc3_)
               {
                  _loc1_.width = 317;
                  if(_loc3_)
                  {
                     _loc1_.height = 35;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr99);
                  }
               }
               _loc1_.id = "moveArea";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr99);
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr99);
         }
         this.moveArea = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr99);
         }
         addr99:
         BindingManager.executeBindings(this,"moveArea",this.moveArea);
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get attentionSign() : BriskImageDynaLib
      {
         return this._230902789attentionSign;
      }
      
      public function set attentionSign(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._230902789attentionSign;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr67);
         }
         this._230902789attentionSign = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && _loc3_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"attentionSign",_loc2_,param1));
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get closeButton() : DynamicImageButton
      {
         return this._312699062closeButton;
      }
      
      public function set closeButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._312699062closeButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"closeButton",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._312699062closeButton = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get contentGroup() : Group
      {
         return this._809612678contentGroup;
      }
      
      public function set contentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._809612678contentGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._809612678contentGroup = param1;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr54);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get moveArea() : Group
      {
         return this._104976386moveArea;
      }
      
      public function set moveArea(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._104976386moveArea;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._104976386moveArea = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moveArea",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get sparkle() : BriskImageDynaLib
      {
         return this._2011710186sparkle;
      }
      
      public function set sparkle(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2011710186sparkle;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sparkle",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._2011710186sparkle = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  §§goto(addr59);
               }
            }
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1893287094titleDisplay = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"titleDisplay",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : MiniLayerWindow
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:MiniLayerWindow) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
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
   }
}

