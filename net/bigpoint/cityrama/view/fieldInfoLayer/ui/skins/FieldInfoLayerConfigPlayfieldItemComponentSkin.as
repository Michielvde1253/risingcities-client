package net.bigpoint.cityrama.view.fieldInfoLayer.ui.skins
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.FieldInfoComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.InfoLayerHeaderComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.InfoLayerEnergyMoodComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.InfoLayerProductionComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.InfoLayerResidentialComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.InfoLayerShopComponent;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class FieldInfoLayerConfigPlayfieldItemComponentSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib4:BriskImageDynaLib;
      
      public var _FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib5:BriskImageDynaLib;
      
      private var _1449269008headerComponent:InfoLayerHeaderComponent;
      
      private var _28398297levelFlavourLabel:LocaLabel;
      
      private var _1605842169levelNumberLabel:LocaLabel;
      
      private var _845656926moodEnergyComponent:InfoLayerEnergyMoodComponent;
      
      private var _366670780productionComponent:InfoLayerProductionComponent;
      
      private var _607607385residentialComponent:InfoLayerResidentialComponent;
      
      private var _665626969shopComponent:InfoLayerShopComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:FieldInfoComponent;
      
      public function FieldInfoLayerConfigPlayfieldItemComponentSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_ || Boolean(this))
         {
            §§push(null);
            if(_loc3_ || _loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(null);
                     if(!_loc4_)
                     {
                        §§pop().§§slot[3] = §§pop();
                        if(!_loc4_)
                        {
                           addr130:
                           §§push(§§newactivation());
                           if(!_loc4_)
                           {
                              §§push(null);
                           }
                           §§pop().§§slot[2] = [];
                           if(_loc3_)
                           {
                              addr135:
                              §§push(§§newactivation());
                              if(_loc3_ || Boolean(this))
                              {
                                 addr143:
                                 §§pop().§§slot[3] = this;
                                 if(!(_loc4_ && _loc3_))
                                 {
                                    if(_watcherSetupUtil == null)
                                    {
                                       if(_loc3_)
                                       {
                                          addr158:
                                          §§push(§§newactivation());
                                          if(_loc3_ || _loc1_)
                                          {
                                             §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_fieldInfoLayer_ui_skins_FieldInfoLayerConfigPlayfieldItemComponentSkinWatcherSetupUtil");
                                             if(_loc3_)
                                             {
                                                §§push(§§newactivation());
                                                if(_loc4_ && _loc3_)
                                                {
                                                }
                                             }
                                             addr250:
                                             this.mxmlContent = [this._FieldInfoLayerConfigPlayfieldItemComponentSkin_VGroup1_c(),this._FieldInfoLayerConfigPlayfieldItemComponentSkin_VGroup2_c()];
                                             if(_loc3_)
                                             {
                                                addr259:
                                                this.currentState = "normal";
                                                if(!_loc4_)
                                                {
                                                   this.addEventListener("creationComplete",this.___FieldInfoLayerConfigPlayfieldItemComponentSkin_SparkSkin1_creationComplete);
                                                   if(_loc3_ || _loc2_)
                                                   {
                                                      states = [new State({
                                                         "name":"normal",
                                                         "overrides":[]
                                                      }),new State({
                                                         "name":"disabled",
                                                         "overrides":[]
                                                      })];
                                                      if(_loc3_ || _loc2_)
                                                      {
                                                      }
                                                   }
                                                }
                                             }
                                             loop0:
                                             while(true)
                                             {
                                                §§push(§§newactivation());
                                                loop1:
                                                while(true)
                                                {
                                                   §§push(§§pop().§§slot[4]);
                                                   loop2:
                                                   while(true)
                                                   {
                                                      §§push(§§newactivation());
                                                      while(§§pop() < §§pop().§§slot[1].length)
                                                      {
                                                         Binding(bindings[i]).execute();
                                                         if(!_loc3_)
                                                         {
                                                            break;
                                                         }
                                                         §§push(§§newactivation());
                                                         if(!_loc4_)
                                                         {
                                                            §§push(§§pop().§§slot[4]);
                                                            if(!_loc4_)
                                                            {
                                                               §§push(uint(§§pop() + 1));
                                                               if(_loc3_)
                                                               {
                                                                  §§push(§§newactivation());
                                                                  if(!_loc4_)
                                                                  {
                                                                     §§pop().§§slot[4] = §§pop();
                                                                     if(!(_loc3_ || _loc3_))
                                                                     {
                                                                        break;
                                                                     }
                                                                     continue loop0;
                                                                  }
                                                                  continue;
                                                               }
                                                            }
                                                            continue loop2;
                                                         }
                                                         continue loop1;
                                                      }
                                                      return;
                                                   }
                                                }
                                             }
                                          }
                                       }
                                    }
                                    addr200:
                                    _watcherSetupUtil.setup(this,function(param1:String):*
                                    {
                                       return target[param1];
                                    },function(param1:String):*
                                    {
                                       return FieldInfoLayerConfigPlayfieldItemComponentSkin[param1];
                                    },bindings,watchers);
                                    if(_loc4_ && _loc1_)
                                    {
                                    }
                                 }
                                 mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr250);
                              }
                           }
                        }
                        mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                        if(_loc3_)
                        {
                        }
                        §§goto(addr250);
                     }
                  }
                  addr188:
                  §§pop().§§slot[5]["init"](null);
                  if(!_loc4_)
                  {
                     §§goto(addr200);
                  }
                  §§goto(addr259);
               }
               addr300:
               §§push(§§newactivation());
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr300);
            }
            this.mx_internal::_watchers = [];
            if(!(_loc4_ && _loc2_))
            {
               this.mx_internal::_bindingsByDestination = {};
               if(_loc3_ || Boolean(this))
               {
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(!_loc4_)
                  {
                     super();
                     if(_loc3_)
                     {
                     }
                     §§goto(addr158);
                  }
               }
               mx_internal::_document = this;
               if(!_loc4_)
               {
                  §§push(§§newactivation());
                  if(!(_loc4_ && _loc2_))
                  {
                     §§pop().§§slot[1] = this._FieldInfoLayerConfigPlayfieldItemComponentSkin_bindingsSetup();
                     if(_loc3_)
                     {
                        §§push(§§newactivation());
                        if(!(_loc4_ && _loc2_))
                        {
                           §§goto(addr130);
                        }
                        §§goto(addr143);
                     }
                  }
                  §§goto(addr188);
               }
               §§goto(addr143);
            }
            §§goto(addr135);
         }
         §§pop().§§slot[4] = 0;
         §§goto(addr250);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            FieldInfoLayerConfigPlayfieldItemComponentSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && _loc3_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr61);
            }
            this.__moduleFactoryInitialized = true;
            addr61:
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.levelFlavourLabel.text = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.expansionBuilding.level");
         }
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib1_c(),this._FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib2_c(),this._FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib3_c()];
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr70:
               _loc1_.document = this;
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr70);
            }
         }
         addr73:
         return _loc1_;
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_top";
               if(_loc2_)
               {
               }
            }
            §§goto(addr63);
         }
         _loc1_.width = 227;
         if(!(_loc3_ && _loc3_))
         {
            addr63:
            _loc1_.height = 12;
            if(!_loc3_)
            {
               addr68:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr76);
            }
            _loc1_.document = this;
            addr76:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_middle";
               if(_loc2_)
               {
               }
               §§goto(addr66);
            }
            §§goto(addr51);
         }
         _loc1_.width = 227;
         if(!_loc3_)
         {
            addr51:
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr66);
                  }
               }
            }
            §§goto(addr66);
         }
         addr66:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_bottom";
               if(_loc2_)
               {
               }
               §§goto(addr73);
            }
            §§goto(addr68);
         }
         _loc1_.width = 227;
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.height = 27;
            if(_loc2_)
            {
               addr68:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr73);
                  }
               }
            }
            §§goto(addr73);
         }
         addr73:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.top = 12;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.width = 228;
               if(_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                     _loc1_.gap = 6;
                     if(!_loc2_)
                     {
                        _loc1_.verticalAlign = "top";
                        if(_loc3_)
                        {
                           _loc1_.horizontalAlign = "center";
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  _loc1_.paddingBottom = 27;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr110);
            }
            §§goto(addr102);
         }
         _loc1_.mxmlContent = [this._FieldInfoLayerConfigPlayfieldItemComponentSkin_InfoLayerHeaderComponent1_i(),this._FieldInfoLayerConfigPlayfieldItemComponentSkin_Group1_c(),this._FieldInfoLayerConfigPlayfieldItemComponentSkin_HGroup1_c(),this._FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib4_i(),this._FieldInfoLayerConfigPlayfieldItemComponentSkin_InfoLayerResidentialComponent1_i(),this._FieldInfoLayerConfigPlayfieldItemComponentSkin_InfoLayerProductionComponent1_i(),this._FieldInfoLayerConfigPlayfieldItemComponentSkin_InfoLayerShopComponent1_i(),this._FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib5_i(),this._FieldInfoLayerConfigPlayfieldItemComponentSkin_InfoLayerEnergyMoodComponent1_i()];
         if(!(_loc2_ && _loc2_))
         {
            addr102:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr110);
         }
         addr110:
         return _loc1_;
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_InfoLayerHeaderComponent1_i() : InfoLayerHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InfoLayerHeaderComponent = new InfoLayerHeaderComponent();
         if(_loc3_)
         {
            _loc1_.id = "headerComponent";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            this.headerComponent = _loc1_;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr75);
         }
         BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
         addr75:
         return _loc1_;
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.height = 1;
            if(_loc2_)
            {
            }
            §§goto(addr49);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
            }
         }
         addr49:
         return _loc1_;
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 85;
            if(_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
               addr57:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr65);
            }
            _loc1_.document = this;
            addr65:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._FieldInfoLayerConfigPlayfieldItemComponentSkin_LocaLabel1_i(),this._FieldInfoLayerConfigPlayfieldItemComponentSkin_LocaLabel2_i()];
         if(_loc2_)
         {
         }
         §§goto(addr57);
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "infoLabel";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.percentWidth = 100;
               if(!_loc3_)
               {
                  _loc1_.maxWidth = 180;
                  if(!_loc3_)
                  {
                     _loc1_.maxDisplayedLines = 2;
                     if(!_loc3_)
                     {
                        _loc1_.setStyle("textAlign","left");
                        if(_loc3_)
                        {
                        }
                     }
                     _loc1_.id = "levelFlavourLabel";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     addr79:
                     this.levelFlavourLabel = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  _loc1_.document = this;
                  if(!_loc3_)
                  {
                     §§goto(addr79);
                  }
               }
            }
            §§goto(addr90);
         }
         BindingManager.executeBindings(this,"levelFlavourLabel",this.levelFlavourLabel);
         addr90:
         return _loc1_;
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "infoLabel";
            if(!_loc3_)
            {
               _loc1_.width = 50;
               if(_loc2_)
               {
                  _loc1_.maxWidth = 50;
                  if(_loc2_)
                  {
                     _loc1_.maxDisplayedLines = 1;
                     if(_loc2_)
                     {
                        _loc1_.setStyle("textAlign","right");
                        if(_loc3_)
                        {
                        }
                        addr62:
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     _loc1_.id = "levelNumberLabel";
                     if(_loc2_)
                     {
                        §§goto(addr62);
                     }
                  }
                  addr79:
                  this.levelNumberLabel = _loc1_;
                  if(_loc2_ || _loc2_)
                  {
                     addr89:
                     BindingManager.executeBindings(this,"levelNumberLabel",this.levelNumberLabel);
                  }
               }
               return _loc1_;
            }
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr79);
         }
         §§goto(addr89);
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_)
            {
            }
            addr68:
            this._FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib4 = _loc1_;
            if(!(_loc3_ && Boolean(this)))
            {
               addr78:
               BindingManager.executeBindings(this,"_FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib4",this._FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib4);
            }
            §§goto(addr84);
         }
         _loc1_.dynaBmpSourceName = "infolayer_divider_new";
         if(_loc2_)
         {
            _loc1_.id = "_FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib4";
            if(_loc2_)
            {
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.document = this;
               if(_loc2_ || _loc2_)
               {
               }
               addr84:
               return _loc1_;
            }
         }
         §§goto(addr68);
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_InfoLayerResidentialComponent1_i() : InfoLayerResidentialComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InfoLayerResidentialComponent = new InfoLayerResidentialComponent();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 85;
            if(_loc3_)
            {
            }
            §§goto(addr54);
         }
         _loc1_.id = "residentialComponent";
         if(_loc3_ || Boolean(_loc1_))
         {
            addr54:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  addr69:
                  BindingManager.executeBindings(this,"residentialComponent",this.residentialComponent);
               }
               §§goto(addr75);
            }
            this.residentialComponent = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr69);
            }
            addr75:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_InfoLayerProductionComponent1_i() : InfoLayerProductionComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:InfoLayerProductionComponent = new InfoLayerProductionComponent();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 85;
            if(!_loc3_)
            {
               _loc1_.id = "productionComponent";
               if(_loc2_)
               {
               }
               addr68:
               this.productionComponent = _loc1_;
               if(!_loc3_)
               {
                  addr73:
                  BindingManager.executeBindings(this,"productionComponent",this.productionComponent);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr73);
               }
            }
            §§goto(addr68);
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_InfoLayerShopComponent1_i() : InfoLayerShopComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InfoLayerShopComponent = new InfoLayerShopComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 85;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "shopComponent";
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr80);
                  }
               }
               this.shopComponent = _loc1_;
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr80);
            }
         }
         BindingManager.executeBindings(this,"shopComponent",this.shopComponent);
         addr80:
         return _loc1_;
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(_loc2_)
               {
               }
               §§goto(addr79);
            }
            _loc1_.id = "_FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib5";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr63:
               this._FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib5 = _loc1_;
               if(_loc2_ || _loc2_)
               {
                  BindingManager.executeBindings(this,"_FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib5",this._FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib5);
               }
            }
            §§goto(addr79);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr63);
         }
         addr79:
         return _loc1_;
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_InfoLayerEnergyMoodComponent1_i() : InfoLayerEnergyMoodComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InfoLayerEnergyMoodComponent = new InfoLayerEnergyMoodComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.id = "moodEnergyComponent";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     addr69:
                     BindingManager.executeBindings(this,"moodEnergyComponent",this.moodEnergyComponent);
                  }
                  §§goto(addr75);
               }
            }
         }
         this.moodEnergyComponent = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr69);
         }
         addr75:
         return _loc1_;
      }
      
      public function ___FieldInfoLayerConfigPlayfieldItemComponentSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      private function _FieldInfoLayerConfigPlayfieldItemComponentSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(§§newactivation());
               if(!_loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(!_loc2_)
                  {
                     §§push(0);
                     if(_loc3_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Boolean
                        {
                           return Boolean(residentialComponent.visible) || Boolean(productionComponent.visible) || Boolean(shopComponent.visible);
                        },null,"_FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib4.visible");
                        if(!(_loc2_ && _loc1_))
                        {
                           §§goto(addr154);
                        }
                     }
                     addr113:
                     §§pop()[§§pop()] = new Binding(this,function():Boolean
                     {
                        return moodEnergyComponent.visible;
                     },null,"_FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib5.visible");
                     if(_loc3_ || _loc1_)
                     {
                        §§push(§§newactivation());
                        if(_loc2_)
                        {
                        }
                        §§goto(addr154);
                     }
                     §§goto(addr153);
                  }
                  addr146:
                  §§pop()[3] = new Binding(this,function():Boolean
                  {
                     return moodEnergyComponent.includeInLayout;
                  },null,"_FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib5.includeInLayout");
                  §§goto(addr153);
               }
            }
            §§push(§§newactivation());
            if(!(_loc2_ && _loc3_))
            {
               §§push(§§pop().§§slot[1]);
               if(_loc3_ || _loc3_)
               {
                  §§push(2);
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr113);
                  }
                  §§goto(addr146);
               }
            }
            §§goto(addr154);
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr146);
         }
         addr154:
         §§push(§§newactivation());
         if(!_loc2_)
         {
            §§push(§§pop().§§slot[1]);
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(1);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§pop()[§§pop()] = new Binding(this,function():Boolean
                  {
                     return Boolean(residentialComponent.includeInLayout) || Boolean(productionComponent.includeInLayout) || Boolean(shopComponent.includeInLayout);
                  },null,"_FieldInfoLayerConfigPlayfieldItemComponentSkin_BriskImageDynaLib4.includeInLayout");
                  if(_loc2_)
                  {
                  }
                  addr153:
                  §§push(§§newactivation());
               }
            }
         }
         return §§pop().§§slot[1];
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
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1449269008headerComponent = param1;
         if(_loc4_ || _loc3_)
         {
            §§goto(addr54);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get levelFlavourLabel() : LocaLabel
      {
         return this._28398297levelFlavourLabel;
      }
      
      public function set levelFlavourLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._28398297levelFlavourLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._28398297levelFlavourLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelFlavourLabel",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get levelNumberLabel() : LocaLabel
      {
         return this._1605842169levelNumberLabel;
      }
      
      public function set levelNumberLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1605842169levelNumberLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1605842169levelNumberLabel = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelNumberLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get moodEnergyComponent() : InfoLayerEnergyMoodComponent
      {
         return this._845656926moodEnergyComponent;
      }
      
      public function set moodEnergyComponent(param1:InfoLayerEnergyMoodComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._845656926moodEnergyComponent;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            §§goto(addr77);
         }
         this._845656926moodEnergyComponent = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodEnergyComponent",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get productionComponent() : InfoLayerProductionComponent
      {
         return this._366670780productionComponent;
      }
      
      public function set productionComponent(param1:InfoLayerProductionComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._366670780productionComponent;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._366670780productionComponent = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"productionComponent",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get residentialComponent() : InfoLayerResidentialComponent
      {
         return this._607607385residentialComponent;
      }
      
      public function set residentialComponent(param1:InfoLayerResidentialComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._607607385residentialComponent;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._607607385residentialComponent = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentialComponent",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get shopComponent() : InfoLayerShopComponent
      {
         return this._665626969shopComponent;
      }
      
      public function set shopComponent(param1:InfoLayerShopComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._665626969shopComponent;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._665626969shopComponent = param1;
                  if(!(_loc4_ && Boolean(param1)))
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"shopComponent",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : FieldInfoComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:FieldInfoComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr72:
      }
   }
}

