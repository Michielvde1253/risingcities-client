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
   import mx.core.ClassFactory;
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
   import net.bigpoint.cityrama.view.common.components.SeparatorList;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.FieldInfoComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.InfoLayerHeaderComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.ModifierValueComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.NeedsItemRenderer;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class FieldInfoNeedsComponentSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1449269008headerComponent:InfoLayerHeaderComponent;
      
      private var _235160899modifierValueComponent:ModifierValueComponent;
      
      private var _1093736667needsList:SeparatorList;
      
      private var _1809672396sellsWithRentLabel:LocaLabel;
      
      private var _1926588729splitter:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:FieldInfoComponent;
      
      public function FieldInfoNeedsComponentSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_)
         {
            §§push(null);
            if(!(_loc3_ && _loc3_))
            {
               §§pop().§§slot[1] = §§pop();
               if(!(_loc3_ && _loc3_))
               {
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                     if(_loc4_ || Boolean(this))
                     {
                        §§pop().§§slot[3] = §§pop();
                        addr136:
                        if(!_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                              §§push(null);
                           }
                        }
                        §§push(§§newactivation());
                        if(!(_loc3_ && _loc2_))
                        {
                           §§pop().§§slot[3] = this;
                           if(_loc4_)
                           {
                              addr196:
                              if(_watcherSetupUtil == null)
                              {
                                 if(_loc4_)
                                 {
                                    addr154:
                                    §§push(§§newactivation());
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_fieldInfoLayer_ui_skins_FieldInfoNeedsComponentSkinWatcherSetupUtil");
                                       addr162:
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          §§push(§§newactivation());
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                       addr260:
                                       this.currentState = "normal";
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          this.addEventListener("creationComplete",this.___FieldInfoNeedsComponentSkin_SparkSkin1_creationComplete);
                                          if(_loc4_ || _loc1_)
                                          {
                                          }
                                       }
                                       §§push(§§newactivation());
                                    }
                                 }
                              }
                              _watcherSetupUtil.setup(this,function(param1:String):*
                              {
                                 return target[param1];
                              },function(param1:String):*
                              {
                                 return FieldInfoNeedsComponentSkin[param1];
                              },bindings,watchers);
                              if(_loc4_)
                              {
                                 addr207:
                                 mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                    if(_loc3_)
                                    {
                                    }
                                 }
                              }
                              addr246:
                              this.mxmlContent = [this._FieldInfoNeedsComponentSkin_VGroup1_c(),this._FieldInfoNeedsComponentSkin_VGroup2_c()];
                              if(_loc4_ || _loc2_)
                              {
                                 §§goto(addr260);
                              }
                           }
                           addr305:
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
                                       if(_loc3_)
                                       {
                                          break;
                                       }
                                       §§push(§§newactivation());
                                       if(_loc4_)
                                       {
                                          §§push(§§pop().§§slot[4]);
                                          if(_loc4_)
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(!_loc4_)
                                             {
                                                continue loop2;
                                             }
                                          }
                                          §§push(§§newactivation());
                                          if(!_loc3_)
                                          {
                                             §§pop().§§slot[4] = §§pop();
                                             if(_loc3_)
                                             {
                                                break;
                                             }
                                             continue loop0;
                                          }
                                          continue;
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
                  §§pop().§§slot[4] = 0;
                  §§goto(addr305);
               }
               addr282:
               states = [new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               })];
               if(!_loc3_)
               {
                  §§goto(addr260);
               }
               §§goto(addr305);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_ || _loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc4_ || _loc2_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_ || _loc2_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_ || Boolean(this))
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!_loc3_)
                        {
                           super();
                           if(_loc4_ || _loc3_)
                           {
                              mx_internal::_document = this;
                              if(!_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(!_loc3_)
                                 {
                                    §§pop().§§slot[1] = this._FieldInfoNeedsComponentSkin_bindingsSetup();
                                    if(_loc4_)
                                    {
                                    }
                                    §§goto(addr260);
                                 }
                                 §§goto(addr162);
                              }
                              §§goto(addr305);
                           }
                           §§goto(addr136);
                        }
                        §§push(§§newactivation());
                        if(!_loc3_)
                        {
                           §§pop().§§slot[2] = [];
                           if(!_loc3_)
                           {
                              §§goto(addr136);
                           }
                           §§goto(addr207);
                        }
                        §§goto(addr162);
                     }
                     §§goto(addr154);
                  }
                  §§goto(addr282);
               }
               §§goto(addr246);
            }
            §§goto(addr196);
         }
         §§pop().§§slot[5]["init"](null);
         if(_loc4_)
         {
            §§goto(addr196);
         }
         §§goto(addr162);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            FieldInfoNeedsComponentSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
            return;
         }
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
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this.sellsWithRentLabel.text = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.commercial.sellsWithRent");
         }
      }
      
      private function _FieldInfoNeedsComponentSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.gap = 0;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               addr69:
               _loc1_.document = this;
               §§goto(addr72);
            }
         }
         _loc1_.mxmlContent = [this._FieldInfoNeedsComponentSkin_BriskImageDynaLib1_c(),this._FieldInfoNeedsComponentSkin_BriskImageDynaLib2_c(),this._FieldInfoNeedsComponentSkin_BriskImageDynaLib3_c()];
         if(!(_loc3_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            addr72:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _FieldInfoNeedsComponentSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_top";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.width = 227;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.height = 12;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr72);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr72);
         }
         _loc1_.document = this;
         addr72:
         return _loc1_;
      }
      
      private function _FieldInfoNeedsComponentSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr55);
         }
         _loc1_.dynaBmpSourceName = "infolayer_base_middle";
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr55);
         }
         addr55:
         _loc1_.width = 227;
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr90);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.document = this;
            }
         }
         addr90:
         return _loc1_;
      }
      
      private function _FieldInfoNeedsComponentSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_bottom";
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr72);
            }
            _loc1_.width = 227;
            if(_loc3_)
            {
            }
            §§goto(addr64);
         }
         _loc1_.height = 27;
         if(_loc3_)
         {
            addr64:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr72);
         }
         addr72:
         return _loc1_;
      }
      
      private function _FieldInfoNeedsComponentSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.top = 12;
            if(!_loc2_)
            {
               _loc1_.width = 226;
               if(_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc2_)
                  {
                     _loc1_.gap = 8;
                     if(_loc3_ || _loc3_)
                     {
                        _loc1_.verticalAlign = "top";
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                        _loc1_.bottom = 27;
                        if(_loc3_)
                        {
                        }
                     }
                     _loc1_.mxmlContent = [this._FieldInfoNeedsComponentSkin_InfoLayerHeaderComponent1_i(),this._FieldInfoNeedsComponentSkin_Group1_c(),this._FieldInfoNeedsComponentSkin_LocaLabel1_i(),this._FieldInfoNeedsComponentSkin_SeparatorList1_i(),this._FieldInfoNeedsComponentSkin_BriskImageDynaLib4_i(),this._FieldInfoNeedsComponentSkin_ModifierValueComponent1_i()];
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr111:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr111);
               }
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoNeedsComponentSkin_InfoLayerHeaderComponent1_i() : InfoLayerHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:InfoLayerHeaderComponent = new InfoLayerHeaderComponent();
         if(!_loc3_)
         {
            _loc1_.id = "headerComponent";
            if(_loc2_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     addr68:
                     BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
                  }
               }
            }
            this.headerComponent = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr68);
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoNeedsComponentSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.height = 2;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr50);
            }
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _FieldInfoNeedsComponentSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "sellsWithRentLabel";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
               §§goto(addr89);
            }
            _loc1_.id = "sellsWithRentLabel";
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr89);
                  }
               }
            }
         }
         this.sellsWithRentLabel = _loc1_;
         if(_loc2_ || _loc2_)
         {
            BindingManager.executeBindings(this,"sellsWithRentLabel",this.sellsWithRentLabel);
         }
         addr89:
         return _loc1_;
      }
      
      private function _FieldInfoNeedsComponentSkin_SeparatorList1_i() : SeparatorList
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SeparatorList = new SeparatorList();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.maxHeight = 83;
               if(_loc3_)
               {
               }
               addr91:
               _loc1_.document = this;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr112);
            }
            _loc1_.minHeight = 1;
            if(_loc3_ || _loc2_)
            {
               _loc1_.itemRenderer = this._FieldInfoNeedsComponentSkin_ClassFactory1_c();
               if(_loc3_ || _loc2_)
               {
                  _loc1_.setStyle("skinClass",NeedsListSkin);
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               _loc1_.id = "needsList";
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     addr112:
                     return _loc1_;
                  }
               }
            }
            §§goto(addr91);
         }
         this.needsList = _loc1_;
         if(_loc3_)
         {
            BindingManager.executeBindings(this,"needsList",this.needsList);
         }
         §§goto(addr91);
      }
      
      private function _FieldInfoNeedsComponentSkin_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_)
         {
            _loc1_.generator = NeedsItemRenderer;
         }
         return _loc1_;
      }
      
      private function _FieldInfoNeedsComponentSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr83);
            }
            _loc1_.id = "splitter";
            if(_loc2_)
            {
            }
            addr66:
            _loc1_.document = this;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr83);
            }
            §§goto(addr93);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr66);
            }
         }
         addr83:
         this.splitter = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr93:
            BindingManager.executeBindings(this,"splitter",this.splitter);
         }
         return _loc1_;
      }
      
      private function _FieldInfoNeedsComponentSkin_ModifierValueComponent1_i() : ModifierValueComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ModifierValueComponent = new ModifierValueComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.id = "modifierValueComponent";
               if(_loc2_)
               {
               }
               §§goto(addr64);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr64);
            }
            §§goto(addr59);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            addr59:
            this.modifierValueComponent = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr64);
         }
         addr64:
         BindingManager.executeBindings(this,"modifierValueComponent",this.modifierValueComponent);
         return _loc1_;
      }
      
      public function ___FieldInfoNeedsComponentSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleCreationComplete();
         }
      }
      
      private function _FieldInfoNeedsComponentSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc1_))
         {
            §§pop().§§slot[1] = [];
            if(_loc2_ || _loc1_)
            {
               §§push(§§newactivation());
               if(_loc3_ && Boolean(this))
               {
               }
               addr93:
               return §§pop().§§slot[1];
               addr92:
            }
            addr91:
            §§goto(addr92);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc3_ && _loc3_))
         {
            §§push(0);
            if(_loc2_)
            {
               §§pop()[§§pop()] = new Binding(this,function():Boolean
               {
                  return needsList.visible;
               },null,"sellsWithRentLabel.visible");
               if(_loc2_)
               {
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(§§pop().§§slot[1]);
                     if(!_loc3_)
                     {
                        §§push(1);
                     }
                  }
                  §§goto(addr92);
               }
               §§goto(addr91);
            }
            §§pop()[§§pop()] = new Binding(this,function():Boolean
            {
               return needsList.includeInLayout;
            },null,"sellsWithRentLabel.includeInLayout");
            §§goto(addr91);
         }
         §§goto(addr93);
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
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1449269008headerComponent = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get modifierValueComponent() : ModifierValueComponent
      {
         return this._235160899modifierValueComponent;
      }
      
      public function set modifierValueComponent(param1:ModifierValueComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._235160899modifierValueComponent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._235160899modifierValueComponent = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"modifierValueComponent",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get needsList() : SeparatorList
      {
         return this._1093736667needsList;
      }
      
      public function set needsList(param1:SeparatorList) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1093736667needsList;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this._1093736667needsList = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"needsList",_loc2_,param1));
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get sellsWithRentLabel() : LocaLabel
      {
         return this._1809672396sellsWithRentLabel;
      }
      
      public function set sellsWithRentLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1809672396sellsWithRentLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1809672396sellsWithRentLabel = param1;
                  if(!_loc4_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sellsWithRentLabel",_loc2_,param1));
         addr62:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1926588729splitter = param1;
                  if(_loc4_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"splitter",_loc2_,param1));
         addr68:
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
               if(!_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_ || Boolean(_loc2_))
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
         addr63:
      }
   }
}

