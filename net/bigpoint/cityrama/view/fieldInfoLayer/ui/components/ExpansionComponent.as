package net.bigpoint.cityrama.view.fieldInfoLayer.ui.components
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
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.SetProperty;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerExpansionVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class ExpansionComponent extends Group implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _ExpansionComponent_BriskImageDynaLib4:BriskImageDynaLib;
      
      public var _ExpansionComponent_BriskImageDynaLib5:BriskImageDynaLib;
      
      public var _ExpansionComponent_BriskImageDynaLib6:BriskImageDynaLib;
      
      private var _1585012474_ExpansionComponent_VGroup1:VGroup;
      
      private var _1585012472_ExpansionComponent_VGroup3:VGroup;
      
      private var _1398066261ccPriceLabel:LocaLabel;
      
      private var _1229032395ddPriceLabel:LocaLabel;
      
      private var _1094425547ddPriceLabelDiscounted:LocaLabel;
      
      private var _332136569lockedFlavour:LocaLabel;
      
      private var _1229408559orLabel:LocaLabel;
      
      private var _123184520saleGroup:VGroup;
      
      private var _119086355saleLabel:LocaLabel;
      
      private var _1244086221saleStrikeThroughGroup:HGroup;
      
      private var _1561827167saleTimerComponent:TimerBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:FieldInfoLayerExpansionVo;
      
      private var _dataIsDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ExpansionComponent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_ || _loc1_)
         {
            §§push(null);
            if(_loc3_ || Boolean(this))
            {
               §§pop().§§slot[1] = §§pop();
               if(!_loc4_)
               {
                  §§push(§§newactivation());
                  if(!(_loc4_ && _loc1_))
                  {
                     §§push(null);
                     if(_loc4_)
                     {
                     }
                     addr61:
                     §§pop().§§slot[5] = §§pop();
                     if(_loc3_ || _loc1_)
                     {
                        this.mx_internal::_bindings = [];
                        if(!_loc4_)
                        {
                           this.mx_internal::_watchers = [];
                           if(_loc3_)
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(_loc3_)
                              {
                                 this.mx_internal::_bindingsBeginWithWord = {};
                                 if(_loc3_)
                                 {
                                 }
                                 addr135:
                                 §§push(§§newactivation());
                                 if(!(_loc4_ && _loc1_))
                                 {
                                    addr143:
                                    §§pop().§§slot[3] = this;
                                    if(!_loc4_)
                                    {
                                       if(_watcherSetupUtil == null)
                                       {
                                          if(!_loc4_)
                                          {
                                             addr153:
                                             §§push(§§newactivation());
                                             if(_loc3_)
                                             {
                                             }
                                             addr376:
                                             §§pop().§§slot[4] = 0;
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
                                                         if(_loc4_ && _loc2_)
                                                         {
                                                            break;
                                                         }
                                                         §§push(§§newactivation());
                                                         if(_loc3_ || _loc2_)
                                                         {
                                                            §§push(§§pop().§§slot[4]);
                                                            if(_loc3_)
                                                            {
                                                               §§push(uint(§§pop() + 1));
                                                               if(_loc3_)
                                                               {
                                                                  §§push(§§newactivation());
                                                                  if(_loc3_)
                                                                  {
                                                                     §§pop().§§slot[4] = §§pop();
                                                                     if(_loc4_)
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
                                       addr183:
                                       _watcherSetupUtil.setup(this,function(param1:String):*
                                       {
                                          return target[param1];
                                       },function(param1:String):*
                                       {
                                          return ExpansionComponent[param1];
                                       },bindings,watchers);
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                    addr168:
                                    §§push(§§newactivation());
                                    if(_loc3_)
                                    {
                                       §§pop().§§slot[5]["init"](null);
                                       if(_loc3_)
                                       {
                                          §§goto(addr183);
                                       }
                                       addr375:
                                       §§push(§§newactivation());
                                    }
                                    §§goto(addr376);
                                 }
                                 addr156:
                                 §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_fieldInfoLayer_ui_components_ExpansionComponentWatcherSetupUtil");
                                 if(_loc3_ || Boolean(this))
                                 {
                                    §§goto(addr168);
                                 }
                                 §§goto(addr183);
                              }
                           }
                           super();
                           if(_loc4_ && _loc1_)
                           {
                           }
                           §§goto(addr375);
                        }
                        addr99:
                        mx_internal::_document = this;
                        if(_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_ || _loc3_)
                           {
                           }
                           §§goto(addr156);
                        }
                        §§goto(addr153);
                     }
                     mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                     if(!(_loc4_ && _loc2_))
                     {
                        mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                        if(_loc3_ || _loc2_)
                        {
                           this.mxmlContent = [this._ExpansionComponent_VGroup1_i(),this._ExpansionComponent_VGroup3_i()];
                           if(_loc4_ && _loc3_)
                           {
                           }
                        }
                     }
                     addr264:
                     states = [new State({
                        "name":"normal",
                        "overrides":[new SetProperty().initializeFromObject({
                           "target":"_ExpansionComponent_VGroup1",
                           "name":"visible",
                           "value":true
                        }),new SetProperty().initializeFromObject({
                           "target":"_ExpansionComponent_VGroup1",
                           "name":"includeInLayout",
                           "value":true
                        }),new SetProperty().initializeFromObject({
                           "target":"_ExpansionComponent_VGroup3",
                           "name":"visible",
                           "value":false
                        }),new SetProperty().initializeFromObject({
                           "target":"_ExpansionComponent_VGroup3",
                           "name":"includeInLayout",
                           "value":false
                        })]
                     }),new State({
                        "name":"disabled",
                        "overrides":[]
                     }),new State({
                        "name":"locked",
                        "overrides":[new SetProperty().initializeFromObject({
                           "target":"_ExpansionComponent_VGroup1",
                           "name":"visible",
                           "value":false
                        }),new SetProperty().initializeFromObject({
                           "target":"_ExpansionComponent_VGroup1",
                           "name":"includeInLayout",
                           "value":false
                        }),new SetProperty().initializeFromObject({
                           "target":"_ExpansionComponent_VGroup3",
                           "name":"visible",
                           "value":true
                        }),new SetProperty().initializeFromObject({
                           "target":"_ExpansionComponent_VGroup3",
                           "name":"includeInLayout",
                           "value":true
                        })]
                     })];
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§goto(addr375);
                     }
                     §§goto(addr153);
                  }
                  §§pop().§§slot[1] = this._ExpansionComponent_bindingsSetup();
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                     }
                     §§goto(addr156);
                  }
                  §§goto(addr153);
               }
               this.currentState = "normal";
               if(!_loc4_)
               {
                  §§goto(addr264);
               }
               §§goto(addr375);
            }
            §§pop().§§slot[3] = §§pop();
            if(_loc3_ || Boolean(this))
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
                  §§goto(addr61);
                  §§push(null);
               }
               §§goto(addr143);
            }
            §§goto(addr99);
         }
         §§pop().§§slot[2] = [];
         if(_loc3_)
         {
            §§goto(addr135);
         }
         §§goto(addr375);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            ExpansionComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:FieldInfoLayerExpansionVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(RandomUtilities.isEqual(param1,this._data));
            if(!_loc3_)
            {
               if(!§§pop())
               {
                  if(!_loc3_)
                  {
                     this._dataIsDirty = true;
                     if(_loc2_)
                     {
                        this._data = param1;
                        if(_loc2_)
                        {
                           §§push(this._data);
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(§§pop() == null);
                              if(_loc3_ && _loc2_)
                              {
                              }
                              addr98:
                              if(§§pop())
                              {
                                 if(_loc2_ || _loc3_)
                                 {
                                    §§pop();
                                    addr101:
                                    if(_loc2_ || _loc2_)
                                    {
                                       §§push(this._data);
                                    }
                                    this.currentState = "locked";
                                    if(_loc2_)
                                    {
                                    }
                                 }
                                 addr97:
                                 §§push(§§pop());
                              }
                              if(§§pop())
                              {
                                 if(_loc2_)
                                 {
                                    §§goto(addr101);
                                 }
                              }
                              else
                              {
                                 this.currentState = "normal";
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                           §§push(§§pop().isLocked);
                           if(!_loc3_)
                           {
                              §§goto(addr97);
                           }
                           §§goto(addr98);
                        }
                     }
                  }
                  invalidateProperties();
               }
            }
            §§push(!§§pop());
            if(_loc2_)
            {
            }
            §§goto(addr98);
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:TimerBarComponentVo = null;
         if(_loc3_ || Boolean(_loc1_))
         {
            super.commitProperties();
            if(_loc3_ || _loc2_)
            {
               §§push(this._dataIsDirty);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        this._dataIsDirty = false;
                        if(_loc3_ || Boolean(this))
                        {
                           this.ccPriceLabel.text = this._data.virtualCurrencyCost;
                           if(_loc3_ || Boolean(_loc1_))
                           {
                              this.ddPriceLabel.text = this._data.realCurrencyCost;
                              if(_loc3_ || _loc2_)
                              {
                                 var _loc2_:*;
                                 this.saleGroup.includeInLayout = _loc2_ = this._data.onSale;
                                 this.saleGroup.visible = _loc2_;
                                 if(_loc3_ || _loc3_)
                                 {
                                 }
                              }
                           }
                        }
                     }
                     this.saleStrikeThroughGroup.includeInLayout = _loc2_ = this._data.onSale;
                     this.saleStrikeThroughGroup.visible = _loc2_;
                     if(_loc4_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr260);
               }
               §§goto(addr130);
            }
            addr130:
            if(§§pop())
            {
               if(_loc4_)
               {
               }
               §§goto(addr260);
            }
            addr211:
            this.ddPriceLabelDiscounted.text = this._data.discountedRealCurrencyCost;
            if(_loc3_)
            {
               this.orLabel.text = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.expansion.or");
               if(!_loc4_)
               {
                  this.saleLabel.text = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.expansion.sale");
                  if(_loc4_ && _loc2_)
                  {
                  }
               }
               §§goto(addr260);
            }
            this.lockedFlavour.text = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.expansion.levelLock",[this._data.unlockLevel]);
            addr260:
            return;
            §§push(this._data.onSale);
         }
         _loc1_ = new TimerBarComponentVo();
         if(_loc3_)
         {
            _loc1_.startTime = 0;
            if(!_loc4_)
            {
               §§push(_loc1_);
               §§push(this._data.saleTimeTotal);
               if(_loc3_ || _loc2_)
               {
                  §§push(§§pop() - this._data.saleTimeLeft);
               }
               §§pop().currentTime = §§pop();
               if(!_loc4_)
               {
                  _loc1_.cycleLength = this._data.saleTimeTotal;
                  if(!_loc4_)
                  {
                     _loc1_.targetTime = this._data.saleTimeTotal;
                     if(_loc3_)
                     {
                     }
                  }
                  _loc1_.waitingForStart = false;
                  if(_loc4_)
                  {
                  }
                  §§goto(addr211);
               }
            }
            addr207:
            this.saleTimerComponent.data = _loc1_;
            §§goto(addr130);
         }
         §§push(this.ddPriceLabel);
         §§push(" ");
         if(_loc3_ || Boolean(_loc1_))
         {
            §§push(§§pop() + this.ddPriceLabel.text);
            if(_loc4_ && Boolean(_loc1_))
            {
            }
            addr204:
            §§pop().text = §§pop();
            if(_loc3_)
            {
               §§goto(addr207);
            }
            §§goto(addr130);
         }
         §§goto(addr204);
         §§push(§§pop() + " ");
      }
      
      private function _ExpansionComponent_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "top";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.gap = 10;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.paddingTop = 10;
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           _loc1_.mxmlContent = [this._ExpansionComponent_VGroup2_i(),this._ExpansionComponent_HGroup3_c(),this._ExpansionComponent_HGroup4_c(),this._ExpansionComponent_HGroup5_c()];
                           if(_loc3_)
                           {
                           }
                           addr95:
                           if(!_loc1_.document)
                           {
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        addr127:
                        BindingManager.executeBindings(this,"_ExpansionComponent_VGroup1",this._ExpansionComponent_VGroup1);
                     }
                     addr117:
                     this._ExpansionComponent_VGroup1 = _loc1_;
                     if(_loc3_ || Boolean(this))
                     {
                        §§goto(addr127);
                     }
                  }
               }
               §§goto(addr133);
            }
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr117);
            }
            §§goto(addr133);
         }
         _loc1_.id = "_ExpansionComponent_VGroup1";
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr95);
         }
         addr133:
         return _loc1_;
      }
      
      private function _ExpansionComponent_VGroup2_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._ExpansionComponent_HGroup1_c(),this._ExpansionComponent_TimerBarComponent1_i(),this._ExpansionComponent_HGroup2_c()];
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.id = "saleGroup";
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr91);
            }
            _loc1_.document = this;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr91);
         }
         this.saleGroup = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"saleGroup",this.saleGroup);
         }
         addr91:
         return _loc1_;
      }
      
      private function _ExpansionComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.gap = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!_loc3_)
                  {
                     _loc1_.width = 157;
                     if(_loc2_)
                     {
                     }
                     addr75:
                     _loc1_.document = this;
                  }
                  addr65:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        §§goto(addr75);
                     }
                  }
               }
            }
            §§goto(addr78);
         }
         _loc1_.mxmlContent = [this._ExpansionComponent_LocaLabel1_i()];
         if(_loc2_)
         {
            §§goto(addr65);
         }
         addr78:
         return _loc1_;
      }
      
      private function _ExpansionComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.styleName = "expansionBlue";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.id = "saleLabel";
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr84);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr84);
         }
         addr84:
         this.saleLabel = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"saleLabel",this.saleLabel);
         }
         return _loc1_;
      }
      
      private function _ExpansionComponent_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.showBoostButton = false;
            if(_loc3_)
            {
               _loc1_.width = 181;
               if(!_loc2_)
               {
                  _loc1_.id = "saleTimerComponent";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               addr79:
               BindingManager.executeBindings(this,"saleTimerComponent",this.saleTimerComponent);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr79);
               }
            }
            this.saleTimerComponent = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr79);
            }
         }
         return _loc1_;
      }
      
      private function _ExpansionComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                  }
                  addr59:
                  _loc1_.mxmlContent = [this._ExpansionComponent_BriskImageDynaLib1_c()];
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr74);
                  }
               }
               _loc1_.height = 4;
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr59);
               }
               §§goto(addr74);
            }
         }
         _loc1_.document = this;
         addr74:
         return _loc1_;
      }
      
      private function _ExpansionComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(_loc2_)
               {
                  _loc1_.width = 157;
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               addr68:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr68);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ExpansionComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.gap = 10;
            if(_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                  }
                  addr78:
                  _loc1_.document = this;
               }
               addr73:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr78);
                  }
               }
            }
            _loc1_.width = 157;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._ExpansionComponent_BriskImageDynaLib2_c(),this._ExpansionComponent_LocaLabel2_i()];
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr73);
         }
         return _loc1_;
      }
      
      private function _ExpansionComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc2_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.dynaBmpSourceName = "layer_cc_icon";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr42);
               }
            }
         }
         addr42:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ExpansionComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr68);
         }
         _loc1_.styleName = "expansionGrey";
         if(_loc2_ || _loc2_)
         {
            _loc1_.id = "ccPriceLabel";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr68);
            }
            addr68:
            _loc1_.document = this;
            if(!_loc3_)
            {
               addr73:
               this.ccPriceLabel = _loc1_;
               if(_loc2_ || _loc2_)
               {
                  BindingManager.executeBindings(this,"ccPriceLabel",this.ccPriceLabel);
               }
            }
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _ExpansionComponent_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.gap = 0;
            if(_loc3_ || _loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr89);
            }
            §§goto(addr69);
         }
         _loc1_.width = 157;
         if(!_loc2_)
         {
            addr69:
            _loc1_.mxmlContent = [this._ExpansionComponent_LocaLabel3_i()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               §§goto(addr89);
            }
            _loc1_.document = this;
            §§goto(addr89);
         }
         addr89:
         return _loc1_;
      }
      
      private function _ExpansionComponent_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_)
            {
               _loc1_.styleName = "expansionBlue";
               if(!_loc2_)
               {
                  _loc1_.id = "orLabel";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr59:
                  this.orLabel = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr70);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr59);
            }
            §§goto(addr70);
         }
         BindingManager.executeBindings(this,"orLabel",this.orLabel);
         addr70:
         return _loc1_;
      }
      
      private function _ExpansionComponent_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.gap = 10;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ || _loc3_)
                  {
                  }
                  _loc1_.mxmlContent = [this._ExpansionComponent_Group2_c(),this._ExpansionComponent_BriskImageDynaLib3_c(),this._ExpansionComponent_Group3_c(),this._ExpansionComponent_LocaLabel5_i(),this._ExpansionComponent_Group4_c()];
                  addr66:
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               §§goto(addr101);
            }
            _loc1_.document = this;
            §§goto(addr101);
         }
         _loc1_.width = 157;
         if(_loc2_)
         {
            §§goto(addr66);
         }
         addr101:
         return _loc1_;
      }
      
      private function _ExpansionComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 50;
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ExpansionComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
            }
            addr58:
            _loc1_.document = this;
            §§goto(addr61);
         }
         _loc1_.dynaBmpSourceName = "infolayer_mm";
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            addr61:
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      private function _ExpansionComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.mxmlContent = [this._ExpansionComponent_LocaLabel4_i(),this._ExpansionComponent_HGroup6_i()];
               if(_loc3_ || _loc2_)
               {
               }
               addr73:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr73);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ExpansionComponent_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_)
            {
            }
            §§goto(addr79);
         }
         _loc1_.styleName = "expansionGrey";
         if(_loc2_)
         {
            _loc1_.id = "ddPriceLabel";
            if(!(_loc3_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr79);
               }
               §§goto(addr68);
            }
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr68:
            this.ddPriceLabel = _loc1_;
            if(!_loc3_)
            {
               addr73:
               BindingManager.executeBindings(this,"ddPriceLabel",this.ddPriceLabel);
            }
            addr79:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _ExpansionComponent_HGroup6_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 80;
            if(_loc2_)
            {
               _loc1_.paddingTop = 2;
               if(!_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.gap = 0;
                     if(!_loc3_)
                     {
                        _loc1_.mxmlContent = [this._ExpansionComponent_BriskImageDynaLib4_i(),this._ExpansionComponent_BriskImageDynaLib5_i(),this._ExpansionComponent_BriskImageDynaLib6_i()];
                        if(_loc3_ && _loc3_)
                        {
                        }
                        addr114:
                        BindingManager.executeBindings(this,"saleStrikeThroughGroup",this.saleStrikeThroughGroup);
                     }
                     _loc1_.id = "saleStrikeThroughGroup";
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     §§goto(addr114);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc2_)
                     {
                     }
                     §§goto(addr114);
                  }
               }
               addr104:
               this.saleStrikeThroughGroup = _loc1_;
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr114);
               }
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr104);
            }
         }
         return _loc1_;
      }
      
      private function _ExpansionComponent_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.height = 5;
            if(!_loc3_)
            {
               _loc1_.width = 5;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "_ExpansionComponent_BriskImageDynaLib4";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr78);
               }
               _loc1_.document = this;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr78);
            }
         }
         BindingManager.executeBindings(this,"_ExpansionComponent_BriskImageDynaLib4",this._ExpansionComponent_BriskImageDynaLib4);
         addr78:
         this._ExpansionComponent_BriskImageDynaLib4 = _loc1_;
         if(_loc3_ && Boolean(_loc1_))
         {
         }
         return _loc1_;
      }
      
      private function _ExpansionComponent_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.height = 5;
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.id = "_ExpansionComponent_BriskImageDynaLib5";
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               addr69:
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            §§goto(addr74);
         }
         addr74:
         this._ExpansionComponent_BriskImageDynaLib5 = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"_ExpansionComponent_BriskImageDynaLib5",this._ExpansionComponent_BriskImageDynaLib5);
         }
         return _loc1_;
      }
      
      private function _ExpansionComponent_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.height = 5;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.width = 5;
               if(_loc2_)
               {
                  _loc1_.id = "_ExpansionComponent_BriskImageDynaLib6";
                  if(_loc2_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           _loc1_.document = this;
                           if(_loc3_ && Boolean(this))
                           {
                           }
                        }
                     }
                  }
                  addr88:
                  BindingManager.executeBindings(this,"_ExpansionComponent_BriskImageDynaLib6",this._ExpansionComponent_BriskImageDynaLib6);
               }
            }
            this._ExpansionComponent_BriskImageDynaLib6 = _loc1_;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr88);
            }
         }
         return _loc1_;
      }
      
      private function _ExpansionComponent_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.styleName = "expansionGrey";
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr83);
            }
            addr78:
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr83);
            }
            §§goto(addr88);
         }
         _loc1_.id = "ddPriceLabelDiscounted";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr78);
               }
               §§goto(addr88);
            }
            §§goto(addr83);
         }
         addr83:
         this.ddPriceLabelDiscounted = _loc1_;
         if(!_loc3_)
         {
            addr88:
            BindingManager.executeBindings(this,"ddPriceLabelDiscounted",this.ddPriceLabelDiscounted);
         }
         return _loc1_;
      }
      
      private function _ExpansionComponent_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 50;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr47);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr47);
            }
         }
         addr47:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ExpansionComponent_VGroup3_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.gap = 10;
                     if(!_loc3_)
                     {
                        _loc1_.paddingTop = 10;
                        if(_loc2_)
                        {
                           _loc1_.mxmlContent = [this._ExpansionComponent_LocaLabel6_i()];
                           if(_loc3_)
                           {
                           }
                           addr95:
                           this._ExpansionComponent_VGroup3 = _loc1_;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     _loc1_.id = "_ExpansionComponent_VGroup3";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                        §§goto(addr95);
                     }
                  }
               }
               BindingManager.executeBindings(this,"_ExpansionComponent_VGroup3",this._ExpansionComponent_VGroup3);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr95);
            }
         }
         return _loc1_;
      }
      
      private function _ExpansionComponent_LocaLabel6_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.maxDisplayedLines = 3;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.maxWidth = 200;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.styleName = "infoLabel";
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr100);
               }
            }
            §§goto(addr94);
         }
         _loc1_.id = "lockedFlavour";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            this.lockedFlavour = _loc1_;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr94:
               BindingManager.executeBindings(this,"lockedFlavour",this.lockedFlavour);
               §§goto(addr100);
            }
         }
         addr100:
         return _loc1_;
      }
      
      private function _ExpansionComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc2_)
            {
               §§push(§§newactivation());
               if(_loc2_ || _loc3_)
               {
               }
               addr96:
               §§push(§§pop().§§slot[1]);
               if(!(_loc3_ && _loc1_))
               {
                  §§push(2);
                  if(!_loc3_)
                  {
                     addr107:
                     §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                     {
                        return new BriskDynaVo("gui_infield_gui_infolayer","infolayer_sale_fontline_right");
                     },null,"_ExpansionComponent_BriskImageDynaLib6.briskDynaVo");
                     if(!_loc3_)
                     {
                        §§goto(addr167);
                     }
                     §§goto(addr146);
                  }
                  addr130:
                  §§pop()[§§pop()] = new Binding(this,function():Boolean
                  {
                     return saleGroup.visible;
                  },null,"ddPriceLabelDiscounted.visible");
                  if(!_loc3_)
                  {
                     addr146:
                     §§push(§§newactivation());
                     if(!(_loc3_ && Boolean(this)))
                     {
                        addr154:
                        §§push(§§pop().§§slot[1]);
                        if(_loc2_)
                        {
                           §§goto(addr157);
                        }
                     }
                     §§goto(addr167);
                  }
                  §§goto(addr165);
               }
               §§push(3);
               if(!_loc3_)
               {
                  §§goto(addr130);
               }
               §§goto(addr158);
            }
            addr88:
            §§push(§§newactivation());
            if(_loc2_ || _loc1_)
            {
               §§goto(addr96);
            }
            §§goto(addr154);
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc3_)
         {
            §§push(0);
            if(!_loc3_)
            {
               §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
               {
                  return new BriskDynaVo("gui_infield_gui_infolayer","infolayer_sale_fontline_left");
               },null,"_ExpansionComponent_BriskImageDynaLib4.briskDynaVo");
               if(!(_loc3_ && _loc1_))
               {
                  §§push(§§newactivation());
                  if(_loc2_)
                  {
                     §§push(§§pop().§§slot[1]);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr158);
                  }
                  §§goto(addr167);
               }
               §§goto(addr158);
            }
            §§goto(addr107);
         }
         §§push(1);
         if(_loc2_ || _loc2_)
         {
            §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
            {
               return new BriskDynaVo("gui_infield_gui_infolayer","infolayer_sale_fontline_middle");
            },null,"_ExpansionComponent_BriskImageDynaLib5.briskDynaVo");
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr88);
            }
            addr167:
            §§push(§§newactivation());
            if(_loc2_)
            {
               §§push(§§pop().§§slot[1]);
               if(_loc3_ && _loc1_)
               {
               }
               addr158:
               §§pop()[4] = new Binding(this,function():Boolean
               {
                  return saleGroup.includeInLayout;
               },null,"ddPriceLabelDiscounted.includeInLayout");
               addr165:
               §§push(§§newactivation());
               addr157:
            }
            return §§pop().§§slot[1];
         }
         §§goto(addr130);
      }
      
      [Bindable(event="propertyChange")]
      public function get _ExpansionComponent_VGroup1() : VGroup
      {
         return this._1585012474_ExpansionComponent_VGroup1;
      }
      
      public function set _ExpansionComponent_VGroup1(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1585012474_ExpansionComponent_VGroup1;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ExpansionComponent_VGroup1",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1585012474_ExpansionComponent_VGroup1 = param1;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr54);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get _ExpansionComponent_VGroup3() : VGroup
      {
         return this._1585012472_ExpansionComponent_VGroup3;
      }
      
      public function set _ExpansionComponent_VGroup3(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1585012472_ExpansionComponent_VGroup3;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1585012472_ExpansionComponent_VGroup3 = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ExpansionComponent_VGroup3",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get ccPriceLabel() : LocaLabel
      {
         return this._1398066261ccPriceLabel;
      }
      
      public function set ccPriceLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1398066261ccPriceLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1398066261ccPriceLabel = param1;
                  if(_loc4_)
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
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"ccPriceLabel",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get ddPriceLabel() : LocaLabel
      {
         return this._1229032395ddPriceLabel;
      }
      
      public function set ddPriceLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1229032395ddPriceLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"ddPriceLabel",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1229032395ddPriceLabel = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§goto(addr49);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get ddPriceLabelDiscounted() : LocaLabel
      {
         return this._1094425547ddPriceLabelDiscounted;
      }
      
      public function set ddPriceLabelDiscounted(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1094425547ddPriceLabelDiscounted;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1094425547ddPriceLabelDiscounted = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"ddPriceLabelDiscounted",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get lockedFlavour() : LocaLabel
      {
         return this._332136569lockedFlavour;
      }
      
      public function set lockedFlavour(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._332136569lockedFlavour;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._332136569lockedFlavour = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lockedFlavour",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get orLabel() : LocaLabel
      {
         return this._1229408559orLabel;
      }
      
      public function set orLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1229408559orLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1229408559orLabel = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"orLabel",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get saleGroup() : VGroup
      {
         return this._123184520saleGroup;
      }
      
      public function set saleGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._123184520saleGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._123184520saleGroup = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"saleGroup",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get saleLabel() : LocaLabel
      {
         return this._119086355saleLabel;
      }
      
      public function set saleLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._119086355saleLabel;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._119086355saleLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"saleLabel",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get saleStrikeThroughGroup() : HGroup
      {
         return this._1244086221saleStrikeThroughGroup;
      }
      
      public function set saleStrikeThroughGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1244086221saleStrikeThroughGroup;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1244086221saleStrikeThroughGroup = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"saleStrikeThroughGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get saleTimerComponent() : TimerBarComponent
      {
         return this._1561827167saleTimerComponent;
      }
      
      public function set saleTimerComponent(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1561827167saleTimerComponent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1561827167saleTimerComponent = param1;
                  if(_loc3_ || Boolean(this))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"saleTimerComponent",_loc2_,param1));
         addr62:
      }
   }
}

