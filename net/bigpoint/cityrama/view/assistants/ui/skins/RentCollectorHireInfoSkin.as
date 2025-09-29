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
   
   public class RentCollectorHireInfoSkin extends SparkSkin implements IStateClient2
   {
      private var _231206217attentionIcon:BriskImageDynaLib;
      
      private var _1378241396bubble:RentCollectorBubbleComponent;
      
      private var _1221270899header:LocaLabel;
      
      private var _177936123infoText:LocaLabel;
      
      private var _1935734112saleIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:RentCollectorInfoComponent;
      
      public function RentCollectorHireInfoSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_ || _loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               §§goto(addr61);
            }
            this.width = 250;
            if(_loc2_ || _loc2_)
            {
               this.minHeight = 90;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr61);
            }
            §§goto(addr80);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr61:
         this.mxmlContent = [this._RentCollectorHireInfoSkin_Group1_c()];
         if(_loc2_ || _loc2_)
         {
            addr80:
            this.currentState = "normal";
            if(_loc1_)
            {
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr43);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr43:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      private function _RentCollectorHireInfoSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._RentCollectorHireInfoSkin_Group2_c()];
                  if(_loc3_)
                  {
                  }
                  §§goto(addr73);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         _loc1_.document = this;
         addr73:
         return _loc1_;
      }
      
      private function _RentCollectorHireInfoSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            addr70:
            _loc1_.document = this;
            §§goto(addr73);
         }
         _loc1_.mxmlContent = [this._RentCollectorHireInfoSkin_RentCollectorBubbleComponent1_i(),this._RentCollectorHireInfoSkin_HGroup1_c(),this._RentCollectorHireInfoSkin_BriskImageDynaLib4_i(),this._RentCollectorHireInfoSkin_BriskImageDynaLib5_i(),this._RentCollectorHireInfoSkin_HGroup2_c(),this._RentCollectorHireInfoSkin_VGroup1_c()];
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr73:
            return _loc1_;
         }
         §§goto(addr70);
      }
      
      private function _RentCollectorHireInfoSkin_RentCollectorBubbleComponent1_i() : RentCollectorBubbleComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RentCollectorBubbleComponent = new RentCollectorBubbleComponent();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.bottom = 0;
               if(_loc2_)
               {
                  _loc1_.right = 0;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr93);
               }
               addr61:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr66);
                  }
               }
            }
            _loc1_.id = "bubble";
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr61);
            }
            addr66:
            _loc1_.document = this;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr93);
         }
         this.bubble = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr93);
         }
         addr93:
         BindingManager.executeBindings(this,"bubble",this.bubble);
         return _loc1_;
      }
      
      private function _RentCollectorHireInfoSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.left = 5;
               if(_loc3_)
               {
                  _loc1_.right = 15;
                  if(!_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.verticalAlign = "middle";
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                     _loc1_.mxmlContent = [this._RentCollectorHireInfoSkin_BriskImageDynaLib1_c(),this._RentCollectorHireInfoSkin_BriskImageDynaLib2_c(),this._RentCollectorHireInfoSkin_BriskImageDynaLib3_c()];
                     addr87:
                     if(!(_loc2_ && Boolean(this)))
                     {
                        addr110:
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || _loc2_)
                           {
                           }
                        }
                     }
                     §§goto(addr123);
                  }
                  _loc1_.document = this;
                  §§goto(addr123);
               }
               _loc1_.top = 9;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr123:
               return _loc1_;
            }
         }
         _loc1_.height = 30;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr87);
         }
         §§goto(addr110);
      }
      
      private function _RentCollectorHireInfoSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
               if(!_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                  }
                  addr63:
                  _loc1_.document = this;
               }
            }
            §§goto(addr66);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr63);
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _RentCollectorHireInfoSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(_loc3_ && Boolean(this))
               {
               }
               addr58:
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
            _loc1_.percentWidth = 90;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr58);
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorHireInfoSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr67);
            }
            addr64:
            _loc1_.document = this;
            §§goto(addr67);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr67:
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _RentCollectorHireInfoSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "infolayer_icon_attention";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.includeInLayout = false;
                  if(_loc3_)
                  {
                     _loc1_.visible = false;
                     if(_loc3_)
                     {
                        _loc1_.left = -8;
                        if(_loc3_)
                        {
                        }
                     }
                     _loc1_.top = -10;
                     if(_loc3_)
                     {
                        _loc1_.id = "attentionIcon";
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr99);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            §§goto(addr109);
         }
         addr99:
         this.attentionIcon = _loc1_;
         if(_loc3_ || _loc3_)
         {
            addr109:
            BindingManager.executeBindings(this,"attentionIcon",this.attentionIcon);
         }
         return _loc1_;
      }
      
      private function _RentCollectorHireInfoSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "infolayer_icon_sale";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.includeInLayout = false;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.visible = false;
                     if(!_loc2_)
                     {
                        _loc1_.left = -25;
                        if(_loc3_ || _loc3_)
                        {
                        }
                        §§goto(addr125);
                     }
                  }
                  §§goto(addr114);
               }
               _loc1_.top = -10;
               if(_loc3_)
               {
                  _loc1_.id = "saleIcon";
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr114:
                  this.saleIcon = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr125);
               }
            }
            addr119:
            BindingManager.executeBindings(this,"saleIcon",this.saleIcon);
            §§goto(addr125);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ && _loc3_)
               {
               }
               addr125:
               return _loc1_;
            }
            §§goto(addr119);
         }
         §§goto(addr114);
      }
      
      private function _RentCollectorHireInfoSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.left = 5;
            if(!_loc2_)
            {
               _loc1_.top = 11;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.right = 10;
                  if(_loc3_)
                  {
                     _loc1_.height = 30;
                     if(!_loc2_)
                     {
                        _loc1_.verticalAlign = "middle";
                        if(_loc2_ && Boolean(this))
                        {
                        }
                        addr91:
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || Boolean(this))
                           {
                           }
                        }
                     }
                  }
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               §§goto(addr104);
            }
            _loc1_.document = this;
            §§goto(addr104);
         }
         _loc1_.mxmlContent = [this._RentCollectorHireInfoSkin_LocaLabel1_i()];
         if(_loc3_ || _loc2_)
         {
            §§goto(addr91);
         }
         addr104:
         return _loc1_;
      }
      
      private function _RentCollectorHireInfoSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "eventName";
            if(_loc3_ || _loc3_)
            {
               _loc1_.maxWidth = 170;
               if(_loc3_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr79);
               }
               §§goto(addr74);
            }
            §§goto(addr57);
         }
         _loc1_.id = "header";
         if(_loc3_)
         {
            addr57:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  addr74:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr79);
               }
               §§goto(addr84);
            }
            addr79:
            this.header = _loc1_;
            if(_loc3_)
            {
               addr84:
               BindingManager.executeBindings(this,"header",this.header);
            }
            return _loc1_;
         }
         §§goto(addr84);
      }
      
      private function _RentCollectorHireInfoSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.left = 5;
            if(!_loc2_)
            {
               _loc1_.right = 15;
               if(_loc2_)
               {
               }
               addr69:
               _loc1_.mxmlContent = [this._RentCollectorHireInfoSkin_LocaLabel2_i(),this._RentCollectorHireInfoSkin_Group3_c()];
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr91);
            }
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
               }
               §§goto(addr88);
            }
            _loc1_.paddingTop = 45;
            if(_loc3_)
            {
               _loc1_.minHeight = 30;
               if(_loc3_)
               {
               }
               §§goto(addr69);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr88:
               _loc1_.document = this;
               addr91:
               return _loc1_;
            }
         }
         §§goto(addr69);
      }
      
      private function _RentCollectorHireInfoSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 60;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr74);
         }
         _loc1_.styleName = "residentialCycleText";
         if(_loc3_ || Boolean(this))
         {
            _loc1_.id = "infoText";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr84);
         }
         addr74:
         this.infoText = _loc1_;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr84:
            BindingManager.executeBindings(this,"infoText",this.infoText);
         }
         return _loc1_;
      }
      
      private function _RentCollectorHireInfoSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.height = 5;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr45);
         }
         _loc1_.document = this;
         addr45:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get attentionIcon() : BriskImageDynaLib
      {
         return this._231206217attentionIcon;
      }
      
      public function set attentionIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._231206217attentionIcon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"attentionIcon",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._231206217attentionIcon = param1;
         if(_loc3_)
         {
            §§goto(addr48);
         }
         addr62:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1378241396bubble = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bubble",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get header() : LocaLabel
      {
         return this._1221270899header;
      }
      
      public function set header(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1221270899header;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1221270899header = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         §§goto(addr59);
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
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoText",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._177936123infoText = param1;
         if(_loc4_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  §§goto(addr60);
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get saleIcon() : BriskImageDynaLib
      {
         return this._1935734112saleIcon;
      }
      
      public function set saleIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1935734112saleIcon;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1935734112saleIcon = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"saleIcon",_loc2_,param1));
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._213507019hostComponent = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
   }
}

