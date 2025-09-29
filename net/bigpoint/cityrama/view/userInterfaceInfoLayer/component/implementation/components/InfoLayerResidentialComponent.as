package net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components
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
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.InfoLayerConfigPlayfieldItemVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class InfoLayerResidentialComponent extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _InfoLayerResidentialComponent_LocaLabel1:LocaLabel;
      
      private var _1132963699baseIncomeIcon:BriskImageDynaLib;
      
      private var _903034022baseincomeLabel:LocaLabel;
      
      private var _500208440timerComponent:TimerBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:InfoLayerConfigPlayfieldItemVo;
      
      private var _dataDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function InfoLayerResidentialComponent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§push(null);
            if(_loc4_ || Boolean(this))
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc3_ && _loc3_))
               {
                  addr169:
                  §§push(§§newactivation());
                  if(_loc4_ || _loc1_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_userInterfaceInfoLayer_component_implementation_components_InfoLayerResidentialComponentWatcherSetupUtil");
                  if(_loc4_)
                  {
                     addr176:
                     §§push(§§newactivation());
                     if(_loc4_ || _loc1_)
                     {
                        addr184:
                        §§pop().§§slot[5]["init"](null);
                        addr277:
                        if(!(_loc3_ && Boolean(this)))
                        {
                           addr201:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return InfoLayerResidentialComponent[param1];
                           },bindings,watchers);
                           if(_loc4_ || Boolean(this))
                           {
                           }
                           addr273:
                           §§push(§§newactivation());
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
                                    if(_loc3_ && Boolean(this))
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(_loc4_ || Boolean(this))
                                    {
                                       §§push(§§pop().§§slot[4]);
                                       if(!_loc3_)
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(_loc3_)
                                          {
                                             continue loop2;
                                          }
                                       }
                                       §§push(§§newactivation());
                                       if(!_loc3_)
                                       {
                                          §§pop().§§slot[4] = §§pop();
                                          if(_loc3_ && _loc2_)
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
                     addr274:
                     §§pop().§§slot[4] = 0;
                     §§goto(addr277);
                  }
                  addr217:
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(!(_loc3_ && _loc3_))
                  {
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc4_)
                     {
                     }
                     §§goto(addr277);
                  }
                  this.percentWidth = 100;
                  if(_loc4_)
                  {
                     addr261:
                     this.mxmlContent = [this._InfoLayerResidentialComponent_VGroup1_c()];
                     if(_loc4_ || Boolean(this))
                     {
                     }
                     §§goto(addr277);
                  }
                  §§goto(addr273);
               }
               addr114:
               §§push(§§newactivation());
               if(_loc4_)
               {
               }
               §§goto(addr274);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && _loc3_))
            {
               this.mx_internal::_bindings = [];
               if(_loc4_ || _loc2_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_ || _loc1_)
                     {
                     }
                     §§goto(addr217);
                  }
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(!(_loc3_ && _loc1_))
                  {
                     super();
                     if(!(_loc3_ && Boolean(this)))
                     {
                        mx_internal::_document = this;
                        if(_loc4_ || _loc1_)
                        {
                           §§goto(addr114);
                        }
                        addr149:
                        if(_watcherSetupUtil == null)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                        §§goto(addr201);
                     }
                     §§goto(addr217);
                  }
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr169);
                  }
                  §§goto(addr184);
               }
               §§goto(addr176);
            }
            addr136:
            §§push(§§newactivation());
            if(!_loc3_)
            {
               §§pop().§§slot[3] = this;
               if(_loc4_ || _loc2_)
               {
                  §§goto(addr149);
               }
               §§goto(addr261);
            }
            §§goto(addr176);
         }
         §§pop().§§slot[1] = this._InfoLayerResidentialComponent_bindingsSetup();
         if(!_loc3_)
         {
            §§push(§§newactivation());
            if(_loc4_ || _loc3_)
            {
               §§pop().§§slot[2] = [];
               if(_loc4_)
               {
                  §§goto(addr136);
               }
               §§goto(addr261);
            }
            §§goto(addr176);
         }
         §§goto(addr169);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && InfoLayerResidentialComponent))
         {
            InfoLayerResidentialComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr48);
            }
            this.__moduleFactoryInitialized = true;
            addr48:
            return;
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
      
      public function set data(param1:InfoLayerConfigPlayfieldItemVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._data = param1;
            if(_loc2_)
            {
            }
            §§goto(addr23);
         }
         this._dataDirty = true;
         addr23:
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:TimerBarComponentVo = null;
         if(_loc3_ || _loc2_)
         {
            super.commitProperties();
            if(_loc3_)
            {
               §§push(this._dataDirty);
               if(!_loc4_)
               {
                  §§push(§§pop());
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr56);
               }
               if(§§pop())
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§pop();
                     if(_loc4_)
                     {
                     }
                     §§goto(addr59);
                  }
               }
               §§goto(addr56);
            }
            addr99:
            §§push(this._data);
            if(!_loc4_)
            {
               addr56:
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     addr59:
                     this._dataDirty = false;
                     if(_loc4_ && _loc3_)
                     {
                     }
                  }
                  addr108:
                  this.baseincomeLabel.text = Math.abs(this._data.baseharvestOutput.outputAmount).toString();
                  var _loc2_:* = this._data.baseharvestOutput.resourceConfig.type;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(_loc2_);
                        if(_loc3_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_ || Boolean(_loc1_))
                              {
                                 §§push(0);
                                 if(_loc4_ && _loc3_)
                                 {
                                    addr250:
                                 }
                              }
                              addr268:
                              switch(§§pop())
                              {
                                 case 0:
                                    §§push(this.baseIncomeIcon);
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§push("pp_icon_small");
                                       if(_loc4_ && _loc3_)
                                       {
                                          addr161:
                                          §§pop().dynaBmpSourceName = §§pop();
                                          if(_loc3_ || _loc3_)
                                          {
                                          }
                                          break;
                                       }
                                       §§pop().dynaBmpSourceName = §§pop();
                                       if(_loc4_)
                                       {
                                       }
                                       break;
                                    }
                                    addr174:
                                    §§pop().dynaBmpSourceName = "ep_icon_small";
                                    addr173:
                                    if(_loc3_)
                                    {
                                    }
                                    break;
                                 case 1:
                                    §§push(this.baseIncomeIcon);
                                    if(_loc3_)
                                    {
                                       §§push("layer_cc_icon_small");
                                       if(!(_loc4_ && Boolean(_loc2_)))
                                       {
                                          §§goto(addr161);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr173);
                                    }
                                    §§goto(addr174);
                                 case 2:
                                    §§goto(addr174);
                                    §§push(this.baseIncomeIcon);
                              }
                              this.timerComponent.visible = this.timerComponent.includeInLayout = !isNaN(this._data.timerCycle);
                              _loc1_ = new TimerBarComponentVo();
                              if(!_loc4_)
                              {
                                 _loc1_.cycleLength = this._data.timerCycle;
                                 if(_loc3_ || _loc3_)
                                 {
                                    _loc1_.waitingForStart = true;
                                    if(_loc3_ || _loc3_)
                                    {
                                       this.timerComponent.data = _loc1_;
                                    }
                                 }
                              }
                           }
                           else
                           {
                              §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                              if(_loc4_ && Boolean(this))
                              {
                              }
                              addr253:
                              §§push(_loc2_);
                           }
                        }
                        addr254:
                        if(§§pop() !== §§pop())
                        {
                           §§push(3);
                        }
                        §§goto(addr268);
                     }
                     §§push(_loc2_);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!_loc4_)
                           {
                              §§push(1);
                              if(!(_loc4_ && _loc3_))
                              {
                                 §§goto(addr250);
                              }
                           }
                           §§goto(addr268);
                        }
                        else
                        {
                           §§goto(addr253);
                           §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                        }
                     }
                     §§goto(addr254);
                  }
                  §§push(2);
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr268);
                  addr118:
               }
               return;
               §§push(§§pop());
            }
            if(§§pop().baseharvestOutput)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§goto(addr108);
               }
               §§goto(addr118);
            }
            §§goto(addr56);
         }
         §§push(this);
         §§push(this);
         §§push(this._data.baseharvestOutput == null);
         if(!(_loc4_ && _loc3_))
         {
            §§push(!§§pop());
         }
         §§pop().includeInLayout = _loc2_ = §§pop();
         §§pop().visible = _loc2_;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr99);
            §§push(this._data);
         }
         §§goto(addr108);
      }
      
      private function _InfoLayerResidentialComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._InfoLayerResidentialComponent_HGroup1_c(),this._InfoLayerResidentialComponent_TimerBarComponent1_i()];
                  if(_loc3_)
                  {
                  }
               }
               addr73:
               _loc1_.document = this;
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr73);
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _InfoLayerResidentialComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.paddingRight = 2;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr79:
                  _loc1_.document = this;
               }
               §§goto(addr82);
            }
         }
         _loc1_.mxmlContent = [this._InfoLayerResidentialComponent_LocaLabel1_i(),this._InfoLayerResidentialComponent_LocaLabel2_i(),this._InfoLayerResidentialComponent_Group2_c()];
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr82:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _InfoLayerResidentialComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.maxDisplayedLines = 2;
            if(_loc2_ || _loc3_)
            {
               _loc1_.styleName = "infoLabelLeft";
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr61);
            }
            §§goto(addr51);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_)
         {
            addr51:
            _loc1_.id = "_InfoLayerResidentialComponent_LocaLabel1";
            if(_loc2_ || Boolean(_loc1_))
            {
               addr61:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr88);
               }
               this._InfoLayerResidentialComponent_LocaLabel1 = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr88);
            }
            addr88:
            BindingManager.executeBindings(this,"_InfoLayerResidentialComponent_LocaLabel1",this._InfoLayerResidentialComponent_LocaLabel1);
            return _loc1_;
         }
         §§goto(addr61);
      }
      
      private function _InfoLayerResidentialComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(!_loc3_)
            {
               _loc1_.styleName = "infoLabel";
               if(!_loc3_)
               {
                  _loc1_.id = "baseincomeLabel";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(this)))
                        {
                           _loc1_.document = this;
                           if(_loc2_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                     this.baseincomeLabel = _loc1_;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"baseincomeLabel",this.baseincomeLabel);
         addr89:
         return _loc1_;
      }
      
      private function _InfoLayerResidentialComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 28;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.height = 36;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._InfoLayerResidentialComponent_BriskImageDynaLib1_i()];
                  if(!(_loc2_ && _loc2_))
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
            }
         }
         return _loc1_;
      }
      
      private function _InfoLayerResidentialComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc2_)
                  {
                     _loc1_.id = "baseIncomeIcon";
                     if(!(_loc2_ && _loc2_))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || Boolean(_loc1_))
                           {
                           }
                           addr84:
                           BindingManager.executeBindings(this,"baseIncomeIcon",this.baseIncomeIcon);
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr84);
               }
               §§goto(addr90);
            }
         }
         this.baseIncomeIcon = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr84);
         }
         addr90:
         return _loc1_;
      }
      
      private function _InfoLayerResidentialComponent_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(_loc2_)
         {
            _loc1_.showBoostButton = false;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.activeTimer = false;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.width = 140;
                  if(!_loc3_)
                  {
                     _loc1_.maxWidth = 160;
                     if(_loc2_ || _loc3_)
                     {
                     }
                     addr66:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(this))
                        {
                           _loc1_.document = this;
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                     }
                  }
                  _loc1_.id = "timerComponent";
                  if(_loc2_)
                  {
                     §§goto(addr66);
                  }
                  §§goto(addr104);
               }
            }
            this.timerComponent = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr104);
         }
         BindingManager.executeBindings(this,"timerComponent",this.timerComponent);
         addr104:
         return _loc1_;
      }
      
      private function _InfoLayerResidentialComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(_loc2_ || _loc3_)
            {
               §§push(§§newactivation());
               if(_loc2_)
               {
               }
               addr65:
               return §§pop().§§slot[1];
               addr64:
            }
            addr63:
            §§goto(addr64);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc3_ && _loc1_))
         {
            §§pop()[0] = new Binding(this,function():String
            {
               var _loc1_:* = LocaUtils.getString("rcl.guiinfolayer.playfielditems","rcl.guiinfolayer.playfielditems.baseincome.label");
               return _loc1_ == undefined ? null : String(_loc1_);
            },null,"_InfoLayerResidentialComponent_LocaLabel1.text");
            §§goto(addr63);
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get baseIncomeIcon() : BriskImageDynaLib
      {
         return this._1132963699baseIncomeIcon;
      }
      
      public function set baseIncomeIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1132963699baseIncomeIcon;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1132963699baseIncomeIcon = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"baseIncomeIcon",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get baseincomeLabel() : LocaLabel
      {
         return this._903034022baseincomeLabel;
      }
      
      public function set baseincomeLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._903034022baseincomeLabel;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this._903034022baseincomeLabel = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"baseincomeLabel",_loc2_,param1));
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get timerComponent() : TimerBarComponent
      {
         return this._500208440timerComponent;
      }
      
      public function set timerComponent(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._500208440timerComponent;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._500208440timerComponent = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timerComponent",_loc2_,param1));
            }
         }
      }
   }
}

