package net.bigpoint.cityrama.view.assistants.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorBubbleComponent;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorInfoComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class RentCollectorIdleInfoSkin extends SparkSkin implements IStateClient2
   {
      private var _1378241396bubble:RentCollectorBubbleComponent;
      
      private var _1221270899header:LocaLabel;
      
      private var _177936123infoText:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:RentCollectorInfoComponent;
      
      public function RentCollectorIdleInfoSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(!(_loc1_ && _loc2_))
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.width = 250;
                  if(_loc2_)
                  {
                     this.minHeight = 90;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr97);
            }
            this.mxmlContent = [this._RentCollectorIdleInfoSkin_Group1_c()];
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr80);
         }
         this.currentState = "normal";
         if(!(_loc1_ && _loc2_))
         {
            addr80:
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            })];
            §§goto(addr97);
         }
         addr97:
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
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      private function _RentCollectorIdleInfoSkin_Group1_c() : Group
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
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._RentCollectorIdleInfoSkin_Group2_c()];
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               addr70:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr70);
               }
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorIdleInfoSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._RentCollectorIdleInfoSkin_RentCollectorBubbleComponent1_i(),this._RentCollectorIdleInfoSkin_HGroup1_c(),this._RentCollectorIdleInfoSkin_BriskImageDynaLib4_c(),this._RentCollectorIdleInfoSkin_HGroup2_c(),this._RentCollectorIdleInfoSkin_VGroup1_c()];
               if(_loc2_)
               {
               }
               addr68:
               _loc1_.document = this;
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr68);
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _RentCollectorIdleInfoSkin_RentCollectorBubbleComponent1_i() : RentCollectorBubbleComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RentCollectorBubbleComponent = new RentCollectorBubbleComponent();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.bottom = 0;
               if(_loc3_)
               {
                  _loc1_.right = 0;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.id = "bubble";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                     §§goto(addr85);
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr79);
         }
         this.bubble = _loc1_;
         if(!_loc2_)
         {
            addr79:
            BindingManager.executeBindings(this,"bubble",this.bubble);
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _RentCollectorIdleInfoSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.gap = 0;
            if(!_loc3_)
            {
               _loc1_.left = 5;
               if(_loc2_)
               {
                  _loc1_.right = 15;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr61);
               }
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               addr61:
               _loc1_.top = 9;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.height = 30;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr104);
            }
            addr99:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr104:
                  _loc1_.document = this;
                  return _loc1_;
               }
            }
            §§goto(addr61);
         }
         _loc1_.mxmlContent = [this._RentCollectorIdleInfoSkin_BriskImageDynaLib1_c(),this._RentCollectorIdleInfoSkin_BriskImageDynaLib2_c(),this._RentCollectorIdleInfoSkin_BriskImageDynaLib3_c()];
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr99);
         }
         §§goto(addr61);
      }
      
      private function _RentCollectorIdleInfoSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
               §§goto(addr76);
            }
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _RentCollectorIdleInfoSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(_loc3_)
               {
                  _loc1_.percentWidth = 90;
                  if(_loc3_)
                  {
                  }
                  addr69:
                  _loc1_.document = this;
               }
            }
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr69);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorIdleInfoSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(!_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         _loc1_.document = this;
         addr77:
         return _loc1_;
      }
      
      private function _RentCollectorIdleInfoSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_icon_demolish";
               if(_loc2_)
               {
                  _loc1_.left = -8;
                  if(_loc2_)
                  {
                  }
                  addr63:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr76);
               }
            }
            §§goto(addr73);
         }
         _loc1_.top = -3;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr63);
         }
         addr73:
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _RentCollectorIdleInfoSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.left = 5;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.top = 11;
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr84);
         }
         _loc1_.right = 10;
         if(_loc3_ || _loc2_)
         {
            _loc1_.height = 30;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && Boolean(this)))
               {
                  addr84:
                  _loc1_.horizontalAlign = "center";
                  if(!_loc2_)
                  {
                     addr89:
                     _loc1_.mxmlContent = [this._RentCollectorIdleInfoSkin_LocaLabel1_i()];
                     if(_loc2_)
                     {
                     }
                     §§goto(addr101);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        §§goto(addr101);
                     }
                  }
                  §§goto(addr101);
               }
               addr101:
               _loc1_.document = this;
               return _loc1_;
            }
            §§goto(addr89);
         }
         §§goto(addr84);
      }
      
      private function _RentCollectorIdleInfoSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "eventName";
            if(_loc3_)
            {
               _loc1_.maxWidth = 170;
               if(!_loc2_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc3_)
                  {
                  }
                  addr52:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                  }
                  this.header = _loc1_;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr90);
               }
            }
            §§goto(addr84);
         }
         _loc1_.id = "header";
         if(_loc3_ || _loc3_)
         {
            §§goto(addr52);
         }
         addr84:
         BindingManager.executeBindings(this,"header",this.header);
         addr90:
         return _loc1_;
      }
      
      private function _RentCollectorIdleInfoSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.left = 5;
            if(_loc2_)
            {
               _loc1_.right = 15;
               if(_loc3_)
               {
               }
               addr68:
               _loc1_.minHeight = 30;
               if(_loc3_)
               {
               }
               §§goto(addr90);
            }
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
               addr90:
               return _loc1_;
            }
            _loc1_.paddingTop = 45;
            if(!_loc3_)
            {
               §§goto(addr68);
            }
            addr87:
            _loc1_.document = this;
            §§goto(addr68);
         }
         _loc1_.mxmlContent = [this._RentCollectorIdleInfoSkin_LocaLabel2_i(),this._RentCollectorIdleInfoSkin_Group3_c()];
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         §§goto(addr87);
      }
      
      private function _RentCollectorIdleInfoSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 60;
            if(_loc3_)
            {
            }
            addr69:
            this.infoText = _loc1_;
            if(_loc3_ || Boolean(this))
            {
               addr79:
               BindingManager.executeBindings(this,"infoText",this.infoText);
            }
            §§goto(addr85);
         }
         _loc1_.styleName = "residentialCycleText";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.id = "infoText";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  addr85:
                  return _loc1_;
               }
               §§goto(addr69);
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               §§goto(addr69);
            }
         }
         §§goto(addr79);
      }
      
      private function _RentCollectorIdleInfoSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.height = 5;
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get bubble() : RentCollectorBubbleComponent
      {
         return this._1378241396bubble;
      }
      
      public function set bubble(param1:RentCollectorBubbleComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1378241396bubble;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1378241396bubble = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bubble",_loc2_,param1));
         addr67:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1221270899header = param1;
                  if(_loc4_ || Boolean(_loc2_))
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoText() : LocaLabel
      {
         return this._177936123infoText;
      }
      
      public function set infoText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._177936123infoText;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._177936123infoText = param1;
                  if(_loc3_)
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
      public function get hostComponent() : RentCollectorInfoComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:RentCollectorInfoComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_)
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr63:
      }
   }
}

