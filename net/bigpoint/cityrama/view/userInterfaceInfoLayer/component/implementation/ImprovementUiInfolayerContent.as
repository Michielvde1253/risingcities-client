package net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation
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
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.constants.ServerImprovementConstants;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.AbstractUIInfolayerComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.ImprovementEfficiencyItemRenderer;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.skins.ImprovementEfficiencyListSkin;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.AbstractUIInfolayerContentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.ImprovementUiInfolayerContentVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class ImprovementUiInfolayerContent extends AbstractUIInfolayerComponent implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         _skinParts = {
            "backgroundGroup":true,
            "topInformation":true,
            "header":true,
            "headerIcon":true,
            "contentGroup":false
         };
      }
      
      private var _163328345efficiencyList:List;
      
      private var _385971994improvementProgressComponent:TimerBarComponent;
      
      private var _181955275qualityLabel:LocaLabel;
      
      private var _559815988qualityText:LocaLabel;
      
      private var _2053116446unlimitedGroup:HGroup;
      
      private var _1554700218unlimitedTimeLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _implementationData:ImprovementUiInfolayerContentVo;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ImprovementUiInfolayerContent()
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
            if(_loc4_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc4_)
               {
                  addr164:
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5]["init"](null);
                  if(_loc4_)
                  {
                     addr176:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return ImprovementUiInfolayerContent[param1];
                     },bindings,watchers);
                     if(_loc4_)
                     {
                        addr187:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc3_)
                        {
                        }
                        addr231:
                        this.mxmlContentFactory = new DeferredInstanceFromFunction(this._ImprovementUiInfolayerContent_Array1_c);
                        if(!(_loc3_ && _loc1_))
                        {
                           addr245:
                           i = 0;
                        }
                        addr248:
                        loop0:
                        while(true)
                        {
                           §§push(§§newactivation());
                           loop1:
                           while(true)
                           {
                              §§push(§§pop().§§slot[4]);
                              while(true)
                              {
                                 §§push(§§newactivation());
                                 while(true)
                                 {
                                    if(§§pop() < §§pop().§§slot[1].length)
                                    {
                                       Binding(bindings[i]).execute();
                                       if(!(_loc4_ || _loc3_))
                                       {
                                          continue loop0;
                                       }
                                       §§push(§§newactivation());
                                       if(_loc3_)
                                       {
                                          continue loop1;
                                       }
                                       §§push(§§pop().§§slot[4]);
                                       if(!_loc4_)
                                       {
                                          break;
                                       }
                                       §§push(uint(§§pop() + 1));
                                       if(!_loc4_)
                                       {
                                          break;
                                       }
                                       §§push(§§newactivation());
                                       if(!_loc4_)
                                       {
                                          continue;
                                       }
                                       §§pop().§§slot[4] = §§pop();
                                       if(!(_loc3_ && _loc1_))
                                       {
                                          continue loop0;
                                       }
                                    }
                                    return;
                                 }
                              }
                           }
                        }
                     }
                     addr204:
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc4_)
                     {
                     }
                     §§goto(addr248);
                  }
                  this.maxWidth = 230;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr231);
               }
               addr85:
               mx_internal::_document = this;
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc1_))
                  {
                     §§pop().§§slot[1] = this._ImprovementUiInfolayerContent_bindingsSetup();
                     if(!_loc3_)
                     {
                        addr108:
                        §§push(§§newactivation());
                        if(_loc4_)
                        {
                        }
                     }
                     §§goto(addr231);
                  }
                  §§goto(addr164);
               }
               §§goto(addr204);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_ || _loc3_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(!(_loc3_ && _loc3_))
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_ && _loc2_)
                     {
                     }
                     §§goto(addr176);
                  }
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(_loc4_ || Boolean(this))
                  {
                     super();
                     if(!_loc3_)
                     {
                        §§goto(addr85);
                     }
                     §§goto(addr176);
                  }
                  §§goto(addr187);
               }
               §§goto(addr108);
            }
            §§goto(addr164);
         }
         §§pop().§§slot[2] = [];
         if(_loc4_)
         {
            §§push(§§newactivation());
            if(_loc4_)
            {
               §§pop().§§slot[3] = this;
               if(!(_loc3_ && _loc2_))
               {
                  if(_watcherSetupUtil == null)
                  {
                     if(_loc4_)
                     {
                        §§push(§§newactivation());
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_userInterfaceInfoLayer_component_implementation_ImprovementUiInfolayerContentWatcherSetupUtil");
                           if(_loc4_)
                           {
                              §§push(§§newactivation());
                              if(_loc4_ || Boolean(this))
                              {
                              }
                           }
                           §§goto(addr187);
                        }
                        §§goto(addr245);
                     }
                  }
                  §§goto(addr176);
               }
               §§goto(addr187);
            }
            §§goto(addr164);
         }
         §§goto(addr245);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            ImprovementUiInfolayerContent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:AbstractUIInfolayerContentVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            if(!(param1 is ImprovementUiInfolayerContentVo))
            {
               throw new ArgumentError("Wrong Vo for this component use ImprovementUiInfolayerContentVo " + this);
            }
            if(_loc2_ && Boolean(param1))
            {
            }
            addr70:
            return;
            addr63:
         }
         this._implementationData = param1 as ImprovementUiInfolayerContentVo;
         if(!_loc2_)
         {
            super.data = param1;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr63);
            }
         }
         §§goto(addr70);
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(Boolean(this._implementationData));
            if(_loc2_ || _loc1_)
            {
               if(§§pop())
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr39);
            }
            §§pop();
            if(!_loc3_)
            {
               addr39:
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     this.efficiencyList.dataProvider = this._implementationData.listOfEffiencies;
                     if(_loc2_)
                     {
                        this.qualityLabel.text = LocaUtils.getString("rcl.guiinfolayer.improvements","rcl.guiinfolayer.improvements.qualitylabel");
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§push(this.qualityText);
                  §§push(LocaUtils);
                  §§push("rcl.guiinfolayer.improvements");
                  §§push("rcl.guiinfolayer.improvements.quality.");
                  if(_loc2_)
                  {
                     §§push(§§pop() + this._implementationData.quality);
                  }
                  §§pop().text = §§pop().getString(§§pop(),§§pop());
               }
               addr402:
               super.commitProperties();
               return;
               §§push(_dirty);
            }
         }
         §§push(this._implementationData);
         if(_loc2_ || _loc2_)
         {
            var _loc1_:* = §§pop().quality;
            if(!(_loc3_ && _loc3_))
            {
               §§push(ServerImprovementConstants.QUALITY_COMMON);
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§push(_loc1_);
                  if(_loc2_ || Boolean(this))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc2_ || _loc2_)
                        {
                           §§push(0);
                           if(_loc3_)
                           {
                           }
                        }
                        addr278:
                        switch(§§pop())
                        {
                           case 0:
                              §§push(this.qualityText);
                              if(!(_loc3_ && Boolean(_loc1_)))
                              {
                                 §§push("improvementQualityCommon");
                                 if(!_loc3_)
                                 {
                                    §§pop().styleName = §§pop();
                                    if(!(_loc2_ || _loc3_))
                                    {
                                       addr116:
                                    }
                                    addr282:
                                    §§push(this.improvementProgressComponent);
                                    if(_loc2_)
                                    {
                                       addr372:
                                       §§push(this.improvementProgressComponent);
                                       §§push(this._implementationData.timerFull == -1);
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          §§push(!§§pop());
                                       }
                                       §§pop().includeInLayout = _loc1_ = §§pop();
                                       §§push(_loc1_);
                                       if(_loc2_ || _loc2_)
                                       {
                                          §§pop().visible = §§pop();
                                          if(!_loc3_)
                                          {
                                             this.unlimitedGroup.includeInLayout = _loc1_ = !this.improvementProgressComponent.visible;
                                             this.unlimitedGroup.visible = _loc1_;
                                             if(!_loc3_)
                                             {
                                                this.unlimitedTimeLabel.text = LocaUtils.getString("rcl.guiinfolayer.improvements","rcl.guiinfolayer.improvements.timer.unlimited");
                                                if(_loc2_ || _loc2_)
                                                {
                                                }
                                                break;
                                             }
                                             addr382:
                                             §§push(this._implementationData);
                                          }
                                       }
                                       §§pop().revertFlow = §§pop();
                                       if(_loc2_)
                                       {
                                          §§goto(addr382);
                                       }
                                       §§goto(addr402);
                                    }
                                    addr394:
                                    §§pop().data = this._implementationData.harvestProgressVo;
                                    if(_loc2_ || _loc1_)
                                    {
                                       §§goto(addr39);
                                    }
                                    break;
                                 }
                                 addr346:
                                 §§push(this.improvementProgressComponent);
                                 if(_loc2_)
                                 {
                                    §§push(this._implementationData);
                                    if(_loc2_ || _loc1_)
                                    {
                                       §§push(§§pop().harvestProgressVo);
                                       if(!_loc3_)
                                       {
                                          §§push(§§pop() == null);
                                          if(_loc2_ || _loc3_)
                                          {
                                             §§push(!§§pop());
                                          }
                                          §§goto(addr372);
                                       }
                                    }
                                 }
                                 §§goto(addr394);
                              }
                              else
                              {
                                 addr127:
                                 §§push("improvementQualityRare");
                                 if(!_loc3_)
                                 {
                                    addr130:
                                    §§pop().styleName = §§pop();
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       addr138:
                                       §§goto(addr282);
                                    }
                                    addr389:
                                    §§goto(addr282);
                                    §§push(this.improvementProgressComponent);
                                 }
                                 §§goto(addr346);
                              }
                              if(_loc2_)
                              {
                                 §§goto(addr282);
                              }
                              §§goto(addr346);
                           case 1:
                              §§push(this.qualityText);
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§push("improvementQualityEpic");
                                 if(!_loc3_)
                                 {
                                    §§pop().styleName = §§pop();
                                    if(_loc2_ || _loc1_)
                                    {
                                       §§goto(addr116);
                                    }
                                    else
                                    {
                                       §§goto(addr138);
                                    }
                                 }
                                 §§goto(addr389);
                              }
                              else
                              {
                                 §§goto(addr127);
                              }
                           case 2:
                              §§push(this.qualityText);
                              if(!(_loc3_ && _loc1_))
                              {
                                 §§goto(addr127);
                              }
                              else
                              {
                                 addr142:
                                 §§push("improvementQualityLegendary");
                              }
                              §§goto(addr143);
                           case 3:
                              §§goto(addr142);
                              §§push(this.qualityText);
                           default:
                              §§goto(addr282);
                        }
                        §§goto(addr39);
                     }
                     else
                     {
                        §§push(ServerImprovementConstants.QUALITY_EPIC);
                        if(!(_loc3_ && _loc3_))
                        {
                           §§push(_loc1_);
                           if(!_loc3_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§push(1);
                                    if(_loc2_ || Boolean(this))
                                    {
                                    }
                                 }
                                 else
                                 {
                                    addr252:
                                    §§push(2);
                                    if(_loc3_ && _loc3_)
                                    {
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(ServerImprovementConstants.QUALITY_RARE);
                                 if(!_loc3_)
                                 {
                                    §§push(_loc1_);
                                    if(_loc2_ || _loc2_)
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(!(_loc3_ && Boolean(this)))
                                          {
                                             §§goto(addr252);
                                          }
                                       }
                                       else
                                       {
                                          §§push(ServerImprovementConstants.QUALITY_LEGENDARY);
                                       }
                                    }
                                 }
                              }
                              §§goto(addr278);
                           }
                        }
                     }
                  }
                  addr264:
                  if(§§pop() !== §§pop())
                  {
                     §§push(4);
                  }
                  §§goto(addr278);
               }
               §§goto(addr264);
               §§push(_loc1_);
            }
            §§push(3);
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr278);
         }
         if(§§pop().harvestProgressVo != null)
         {
            if(_loc2_)
            {
               §§goto(addr130);
            }
         }
         §§goto(addr39);
      }
      
      private function _ImprovementUiInfolayerContent_Array1_c() : Array
      {
         return [this._ImprovementUiInfolayerContent_VGroup1_c()];
      }
      
      private function _ImprovementUiInfolayerContent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.maxWidth = 200;
                  if(_loc3_)
                  {
                     _loc1_.paddingLeft = 5;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr89);
               }
               §§goto(addr86);
            }
            addr81:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr86:
                  _loc1_.document = this;
                  §§goto(addr89);
               }
            }
            §§goto(addr89);
         }
         _loc1_.paddingRight = 5;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._ImprovementUiInfolayerContent_HGroup1_c(),this._ImprovementUiInfolayerContent_BriskImageDynaLib1_c(),this._ImprovementUiInfolayerContent_List1_i(),this._ImprovementUiInfolayerContent_BriskImageDynaLib2_c(),this._ImprovementUiInfolayerContent_TimerBarComponent1_i(),this._ImprovementUiInfolayerContent_HGroup2_i()];
            if(_loc3_)
            {
            }
            addr89:
            return _loc1_;
         }
         §§goto(addr81);
      }
      
      private function _ImprovementUiInfolayerContent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._ImprovementUiInfolayerContent_LocaLabel1_i(),this._ImprovementUiInfolayerContent_LocaLabel2_i()];
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(this)))
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementUiInfolayerContent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_)
            {
               _loc1_.styleName = "infoLabelLeft";
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr47);
            }
            _loc1_.percentWidth = 50;
            if(_loc3_)
            {
               §§goto(addr47);
            }
            §§goto(addr64);
         }
         BindingManager.executeBindings(this,"qualityLabel",this.qualityLabel);
         addr47:
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            _loc1_.id = "qualityLabel";
            if(!_loc2_)
            {
               addr64:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            this.qualityLabel = _loc1_;
            if(_loc2_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementUiInfolayerContent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentWidth = 50;
               if(_loc3_)
               {
                  _loc1_.styleName = "infoLabelRight";
                  if(_loc3_)
                  {
                  }
                  addr52:
                  _loc1_.id = "qualityText";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     addr79:
                     this.qualityText = _loc1_;
                     if(!_loc2_)
                     {
                        BindingManager.executeBindings(this,"qualityText",this.qualityText);
                     }
                  }
               }
               addr69:
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr79);
               }
            }
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               §§goto(addr52);
            }
            §§goto(addr69);
         }
         return _loc1_;
      }
      
      private function _ImprovementUiInfolayerContent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr67);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr67:
         return _loc1_;
      }
      
      private function _ImprovementUiInfolayerContent_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.itemRenderer = this._ImprovementUiInfolayerContent_ClassFactory1_c();
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.setStyle("skinClass",ImprovementEfficiencyListSkin);
                  if(_loc2_)
                  {
                     _loc1_.id = "efficiencyList";
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                     }
                     addr90:
                     this.efficiencyList = _loc1_;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr100:
                  BindingManager.executeBindings(this,"efficiencyList",this.efficiencyList);
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr90);
         }
         §§goto(addr100);
      }
      
      private function _ImprovementUiInfolayerContent_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.generator = ImprovementEfficiencyItemRenderer;
         }
         return _loc1_;
      }
      
      private function _ImprovementUiInfolayerContent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ImprovementUiInfolayerContent_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.showBoostButton = false;
            if(_loc3_ || _loc3_)
            {
               _loc1_.width = 160;
               if(_loc3_ || Boolean(this))
               {
               }
               addr57:
               _loc1_.id = "improvementProgressComponent";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                  }
               }
               this.improvementProgressComponent = _loc1_;
               if(_loc3_ || _loc3_)
               {
                  BindingManager.executeBindings(this,"improvementProgressComponent",this.improvementProgressComponent);
               }
            }
            §§goto(addr105);
         }
         _loc1_.revertFlow = true;
         if(!_loc2_)
         {
            §§goto(addr57);
         }
         addr105:
         return _loc1_;
      }
      
      private function _ImprovementUiInfolayerContent_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.paddingLeft = 5;
               if(_loc3_ && Boolean(this))
               {
               }
               addr75:
               _loc1_.id = "unlimitedGroup";
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr102);
            }
            addr85:
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr102);
               }
               addr102:
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
                  addr112:
                  this.unlimitedGroup = _loc1_;
                  if(_loc2_)
                  {
                     addr117:
                     BindingManager.executeBindings(this,"unlimitedGroup",this.unlimitedGroup);
                  }
               }
               return _loc1_;
            }
            §§goto(addr112);
         }
         _loc1_.paddingRight = 5;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._ImprovementUiInfolayerContent_BriskImageDynaLib3_c(),this._ImprovementUiInfolayerContent_LocaLabel3_i()];
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr75);
               }
               §§goto(addr85);
            }
         }
         §§goto(addr117);
      }
      
      private function _ImprovementUiInfolayerContent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "timer_clock";
               if(_loc3_)
               {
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
      
      private function _ImprovementUiInfolayerContent_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(!_loc2_)
            {
               _loc1_.styleName = "epicUnlimitedLabel";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                     _loc1_.id = "unlimitedTimeLabel";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               addr79:
               this.unlimitedTimeLabel = _loc1_;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr95);
            }
            §§goto(addr89);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               addr89:
               BindingManager.executeBindings(this,"unlimitedTimeLabel",this.unlimitedTimeLabel);
               addr95:
               return _loc1_;
            }
         }
         §§goto(addr79);
      }
      
      private function _ImprovementUiInfolayerContent_bindingsSetup() : Array
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Array = [];
         if(!_loc2_)
         {
            _loc1_[0] = new Binding(this,null,null,"efficiencyList.maxWidth","maxWidth");
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get efficiencyList() : List
      {
         return this._163328345efficiencyList;
      }
      
      public function set efficiencyList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._163328345efficiencyList;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this._163328345efficiencyList = param1;
         if(_loc3_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"efficiencyList",_loc2_,param1));
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementProgressComponent() : TimerBarComponent
      {
         return this._385971994improvementProgressComponent;
      }
      
      public function set improvementProgressComponent(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._385971994improvementProgressComponent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._385971994improvementProgressComponent = param1;
                  if(_loc3_ || _loc3_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementProgressComponent",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get qualityLabel() : LocaLabel
      {
         return this._181955275qualityLabel;
      }
      
      public function set qualityLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._181955275qualityLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._181955275qualityLabel = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"qualityLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get qualityText() : LocaLabel
      {
         return this._559815988qualityText;
      }
      
      public function set qualityText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._559815988qualityText;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._559815988qualityText = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"qualityText",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get unlimitedGroup() : HGroup
      {
         return this._2053116446unlimitedGroup;
      }
      
      public function set unlimitedGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2053116446unlimitedGroup;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2053116446unlimitedGroup = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"unlimitedGroup",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr60);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get unlimitedTimeLabel() : LocaLabel
      {
         return this._1554700218unlimitedTimeLabel;
      }
      
      public function set unlimitedTimeLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1554700218unlimitedTimeLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1554700218unlimitedTimeLabel = param1;
                  if(_loc3_ && Boolean(_loc2_))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"unlimitedTimeLabel",_loc2_,param1));
         addr68:
      }
   }
}

