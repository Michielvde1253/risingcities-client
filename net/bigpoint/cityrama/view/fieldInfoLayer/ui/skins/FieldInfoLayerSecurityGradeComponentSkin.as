package net.bigpoint.cityrama.view.fieldInfoLayer.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.FieldInfoComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.InfoLayerHeaderComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.SecurityStatusComponent;
   import spark.components.Group;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class FieldInfoLayerSecurityGradeComponentSkin extends SparkSkin implements IStateClient2
   {
      private var _1449269008headerComponent:InfoLayerHeaderComponent;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _698432686securityStatus:SecurityStatusComponent;
      
      private var _1926588729splitter:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:FieldInfoComponent;
      
      public function FieldInfoLayerSecurityGradeComponentSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc2_ && _loc1_)
            {
            }
            addr71:
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            })];
            §§goto(addr88);
         }
         mx_internal::_document = this;
         if(_loc1_ || _loc1_)
         {
            this.mxmlContent = [this._FieldInfoLayerSecurityGradeComponentSkin_VGroup1_c(),this._FieldInfoLayerSecurityGradeComponentSkin_VGroup2_c()];
            if(!(_loc2_ && _loc2_))
            {
               this.currentState = "normal";
               if(_loc2_)
               {
               }
               addr88:
               return;
            }
         }
         §§goto(addr71);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     return;
                  }
               }
            }
            §§goto(addr48);
         }
         this.__moduleFactoryInitialized = true;
         addr48:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      private function _FieldInfoLayerSecurityGradeComponentSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._FieldInfoLayerSecurityGradeComponentSkin_BriskImageDynaLib1_c(),this._FieldInfoLayerSecurityGradeComponentSkin_BriskImageDynaLib2_c(),this._FieldInfoLayerSecurityGradeComponentSkin_BriskImageDynaLib3_c()];
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr74:
                  _loc1_.document = this;
               }
            }
            §§goto(addr77);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr74);
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _FieldInfoLayerSecurityGradeComponentSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
            }
            §§goto(addr41);
         }
         _loc1_.dynaBmpSourceName = "infolayer_base_top";
         if(_loc2_)
         {
            addr41:
            _loc1_.width = 227;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.height = 12;
               if(!(_loc3_ && _loc3_))
               {
                  addr68:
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
         §§goto(addr68);
      }
      
      private function _FieldInfoLayerSecurityGradeComponentSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_middle";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.width = 227;
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               addr77:
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     addr87:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.percentHeight = 100;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr77);
         }
         §§goto(addr87);
      }
      
      private function _FieldInfoLayerSecurityGradeComponentSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
            }
            §§goto(addr37);
         }
         _loc1_.dynaBmpSourceName = "infolayer_base_bottom";
         if(_loc3_)
         {
            addr37:
            _loc1_.width = 227;
            if(!(_loc2_ && Boolean(this)))
            {
               addr54:
               _loc1_.height = 27;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr72);
            }
            _loc1_.document = this;
            addr72:
            return _loc1_;
         }
         §§goto(addr54);
      }
      
      private function _FieldInfoLayerSecurityGradeComponentSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.top = 12;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.width = 226;
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.gap = 5;
                     if(_loc3_)
                     {
                        _loc1_.verticalAlign = "top";
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                     }
                     addr113:
                     _loc1_.document = this;
                  }
                  §§goto(addr116);
               }
               _loc1_.mxmlContent = [this._FieldInfoLayerSecurityGradeComponentSkin_InfoLayerHeaderComponent1_i(),this._FieldInfoLayerSecurityGradeComponentSkin_VGroup3_c()];
               addr82:
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr113);
            }
            §§goto(addr103);
         }
         _loc1_.bottom = 27;
         if(_loc3_)
         {
            §§goto(addr82);
         }
         addr103:
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr113);
            }
         }
         addr116:
         return _loc1_;
      }
      
      private function _FieldInfoLayerSecurityGradeComponentSkin_InfoLayerHeaderComponent1_i() : InfoLayerHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InfoLayerHeaderComponent = new InfoLayerHeaderComponent();
         if(_loc3_ || _loc3_)
         {
            _loc1_.id = "headerComponent";
            if(_loc3_)
            {
            }
            §§goto(addr75);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr69:
               BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
            }
            §§goto(addr75);
         }
         this.headerComponent = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr69);
         }
         addr75:
         return _loc1_;
      }
      
      private function _FieldInfoLayerSecurityGradeComponentSkin_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "top";
            if(_loc3_ || _loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.width = 226;
                  if(!_loc2_)
                  {
                     _loc1_.gap = 2;
                     if(_loc3_)
                     {
                        _loc1_.mxmlContent = [this._FieldInfoLayerSecurityGradeComponentSkin_LocaLabel1_i(),this._FieldInfoLayerSecurityGradeComponentSkin_Group1_c(),this._FieldInfoLayerSecurityGradeComponentSkin_BriskImageDynaLib4_i(),this._FieldInfoLayerSecurityGradeComponentSkin_Group2_c(),this._FieldInfoLayerSecurityGradeComponentSkin_SecurityStatusComponent1_i()];
                        if(_loc3_ || Boolean(_loc1_))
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
               }
               §§goto(addr97);
            }
         }
         _loc1_.document = this;
         addr97:
         return _loc1_;
      }
      
      private function _FieldInfoLayerSecurityGradeComponentSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.width = 207;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.maxDisplayedLines = 3;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.styleName = "infoLabel";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.id = "infoLabel";
                     if(!(_loc3_ && Boolean(this)))
                     {
                        if(!_loc1_.document)
                        {
                           if(!(_loc3_ && _loc3_))
                           {
                              _loc1_.document = this;
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        this.infoLabel = _loc1_;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr104);
         }
         BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
         addr104:
         return _loc1_;
      }
      
      private function _FieldInfoLayerSecurityGradeComponentSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 4;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerSecurityGradeComponentSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr93);
         }
         _loc1_.dynaBmpSourceName = "infolayer_divider_new";
         if(_loc2_ || _loc3_)
         {
            _loc1_.id = "splitter";
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               addr88:
               this.splitter = _loc1_;
               if(_loc2_)
               {
                  §§goto(addr93);
               }
            }
            _loc1_.document = this;
            if(_loc2_ || _loc2_)
            {
               §§goto(addr88);
            }
            §§goto(addr93);
         }
         addr93:
         BindingManager.executeBindings(this,"splitter",this.splitter);
         return _loc1_;
      }
      
      private function _FieldInfoLayerSecurityGradeComponentSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.height = 4;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr45);
            }
         }
         _loc1_.document = this;
         addr45:
         return _loc1_;
      }
      
      private function _FieldInfoLayerSecurityGradeComponentSkin_SecurityStatusComponent1_i() : SecurityStatusComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SecurityStatusComponent = new SecurityStatusComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.id = "securityStatus";
            if(_loc3_)
            {
            }
            §§goto(addr49);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr49:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr54:
                  this.securityStatus = _loc1_;
                  if(!_loc2_)
                  {
                     addr59:
                     BindingManager.executeBindings(this,"securityStatus",this.securityStatus);
                  }
               }
               return _loc1_;
            }
            §§goto(addr59);
         }
         §§goto(addr54);
      }
      
      [Bindable(event="propertyChange")]
      public function get headerComponent() : InfoLayerHeaderComponent
      {
         return this._1449269008headerComponent;
      }
      
      public function set headerComponent(param1:InfoLayerHeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1449269008headerComponent;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1449269008headerComponent = param1;
         if(!_loc3_)
         {
            §§goto(addr54);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get infoLabel() : LocaLabel
      {
         return this._1213523686infoLabel;
      }
      
      public function set infoLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1213523686infoLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._1213523686infoLabel = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get securityStatus() : SecurityStatusComponent
      {
         return this._698432686securityStatus;
      }
      
      public function set securityStatus(param1:SecurityStatusComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._698432686securityStatus;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._698432686securityStatus = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityStatus",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get splitter() : BriskImageDynaLib
      {
         return this._1926588729splitter;
      }
      
      public function set splitter(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1926588729splitter;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1926588729splitter = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"splitter",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : FieldInfoComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:FieldInfoComponent) : void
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
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr68:
      }
   }
}

