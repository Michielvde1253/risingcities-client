package net.bigpoint.cityrama.view.assistants.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.assistants.ui.components.PatrolInfoComponent;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorBubbleComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class PatrolVacantInfoSkin extends SparkSkin implements IStateClient2
   {
      private var _1378241396bubble:RentCollectorBubbleComponent;
      
      private var _1221270899header:LocaLabel;
      
      private var _177936123infoText:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:PatrolInfoComponent;
      
      public function PatrolVacantInfoSkin()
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
                  this.width = 250;
                  if(_loc2_ || Boolean(this))
                  {
                     this.minHeight = 90;
                     if(!_loc1_)
                     {
                        this.mxmlContent = [this._PatrolVacantInfoSkin_Group1_c()];
                        if(_loc2_ || _loc1_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr97);
            }
         }
         this.currentState = "normal";
         if(!_loc1_)
         {
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            })];
         }
         addr97:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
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
      
      private function _PatrolVacantInfoSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && _loc3_)
               {
               }
            }
            _loc1_.mxmlContent = [this._PatrolVacantInfoSkin_Group2_c()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr69);
            }
         }
         _loc1_.document = this;
         addr69:
         return _loc1_;
      }
      
      private function _PatrolVacantInfoSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.mxmlContent = [this._PatrolVacantInfoSkin_RentCollectorBubbleComponent1_i(),this._PatrolVacantInfoSkin_HGroup1_c(),this._PatrolVacantInfoSkin_BriskImageDynaLib4_c(),this._PatrolVacantInfoSkin_HGroup2_c(),this._PatrolVacantInfoSkin_VGroup1_c()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr74);
            }
         }
         addr74:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _PatrolVacantInfoSkin_RentCollectorBubbleComponent1_i() : RentCollectorBubbleComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RentCollectorBubbleComponent = new RentCollectorBubbleComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.bottom = 0;
               if(_loc3_)
               {
                  _loc1_.right = 0;
                  if(_loc3_)
                  {
                  }
               }
               addr84:
               BindingManager.executeBindings(this,"bubble",this.bubble);
            }
            §§goto(addr90);
         }
         _loc1_.id = "bubble";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr84);
               }
            }
            this.bubble = _loc1_;
            if(_loc3_)
            {
               §§goto(addr84);
            }
         }
         addr90:
         return _loc1_;
      }
      
      private function _PatrolVacantInfoSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.gap = 0;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.left = 5;
               if(_loc2_)
               {
                  _loc1_.right = 15;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr107);
            }
            addr56:
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.top = 9;
               if(_loc2_)
               {
                  _loc1_.height = 30;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr104:
                  _loc1_.document = this;
               }
               §§goto(addr107);
            }
            _loc1_.mxmlContent = [this._PatrolVacantInfoSkin_BriskImageDynaLib1_c(),this._PatrolVacantInfoSkin_BriskImageDynaLib2_c(),this._PatrolVacantInfoSkin_BriskImageDynaLib3_c()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr107:
               return _loc1_;
            }
            §§goto(addr104);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_)
         {
         }
         §§goto(addr56);
      }
      
      private function _PatrolVacantInfoSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr53);
         }
         _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
            }
            §§goto(addr58);
         }
         addr53:
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr58:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _PatrolVacantInfoSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr73);
            }
         }
         _loc1_.percentWidth = 90;
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         addr73:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _PatrolVacantInfoSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(_loc2_)
               {
               }
               addr64:
               _loc1_.document = this;
            }
            §§goto(addr67);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            addr67:
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _PatrolVacantInfoSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_icon_attention";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.left = -8;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.top = -10;
                     if(_loc3_)
                     {
                     }
                     addr68:
                     _loc1_.document = this;
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        §§goto(addr68);
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _PatrolVacantInfoSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.left = 5;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.top = 11;
               if(!_loc2_)
               {
                  _loc1_.right = 10;
                  if(!_loc2_)
                  {
                     _loc1_.height = 30;
                     if(!_loc2_)
                     {
                        _loc1_.verticalAlign = "middle";
                        if(!_loc2_)
                        {
                           _loc1_.horizontalAlign = "center";
                           if(_loc3_ || Boolean(this))
                           {
                           }
                        }
                        addr96:
                        _loc1_.document = this;
                     }
                  }
               }
               §§goto(addr99);
            }
            §§goto(addr86);
         }
         _loc1_.mxmlContent = [this._PatrolVacantInfoSkin_LocaLabel1_i()];
         if(_loc3_ || _loc2_)
         {
            addr86:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr96);
               }
            }
            addr99:
            return _loc1_;
         }
         §§goto(addr96);
      }
      
      private function _PatrolVacantInfoSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "eventName";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.maxWidth = 170;
               if(_loc2_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(!_loc3_)
                  {
                     _loc1_.id = "header";
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr68);
               }
               addr63:
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
            BindingManager.executeBindings(this,"header",this.header);
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr63);
            }
            §§goto(addr68);
         }
         addr68:
         this.header = _loc1_;
         if(_loc2_ || _loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _PatrolVacantInfoSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.left = 5;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.right = 15;
               if(_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  addr61:
                  _loc1_.paddingTop = 45;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
                  §§goto(addr61);
               }
            }
            addr97:
            _loc1_.document = this;
            §§goto(addr100);
         }
         _loc1_.minHeight = 30;
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._PatrolVacantInfoSkin_LocaLabel2_i(),this._PatrolVacantInfoSkin_Group3_c()];
            if(_loc3_)
            {
            }
            addr100:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr97);
            }
         }
         §§goto(addr97);
      }
      
      private function _PatrolVacantInfoSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 60;
            if(_loc2_)
            {
               _loc1_.styleName = "residentialCycleText";
               if(_loc2_)
               {
                  _loc1_.id = "infoText";
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr56:
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr73:
                     this.infoText = _loc1_;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  BindingManager.executeBindings(this,"infoText",this.infoText);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr56);
               }
            }
            §§goto(addr73);
         }
         return _loc1_;
      }
      
      private function _PatrolVacantInfoSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 5;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr39);
         }
         _loc1_.document = this;
         addr39:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get bubble() : RentCollectorBubbleComponent
      {
         return this._1378241396bubble;
      }
      
      public function set bubble(param1:RentCollectorBubbleComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1378241396bubble;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bubble",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1378241396bubble = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr54);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get header() : LocaLabel
      {
         return this._1221270899header;
      }
      
      public function set header(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1221270899header;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1221270899header = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get infoText() : LocaLabel
      {
         return this._177936123infoText;
      }
      
      public function set infoText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._177936123infoText;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._177936123infoText = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoText",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : PatrolInfoComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:PatrolInfoComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr69:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
            §§goto(addr77);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr69);
            }
         }
         addr77:
      }
   }
}

