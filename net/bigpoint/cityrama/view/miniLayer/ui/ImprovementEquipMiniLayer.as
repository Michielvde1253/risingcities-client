package net.bigpoint.cityrama.view.miniLayer.ui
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
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.resources.ResourceManager;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.miniLayer.vo.ImprovementInfoMiniLayerComponentVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.ImprovementMiniLayerVo;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.miniLayer.ImprovementEquipMiniLayerMediator;
   import net.bigpoint.cityrama.view.miniLayer.components.ImprovementInfoMiniLayerComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class ImprovementEquipMiniLayer extends MiniLayerWindow implements IBindingClient
   {
      public static const EQUIP_IMPROVEMENT:String = "EQUIP_IMPROVEMENT";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc2_)
      {
         EQUIP_IMPROVEMENT = "EQUIP_IMPROVEMENT";
         if(_loc1_ || _loc1_)
         {
         }
         §§goto(addr61);
      }
      
      private static var _skinParts:Object = {
         "moveArea":false,
         "sparkle":false,
         "closeButton":false,
         "controlBarGroup":false,
         "attentionSign":false,
         "contentGroup":false,
         "titleDisplay":false
      };
      
      addr61:
      
      private var _1924622462equipButton:MultistateButton;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _2062861329infoComponent:ImprovementInfoMiniLayerComponent;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ImprovementMiniLayerVo;
      
      private var _isDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ImprovementEquipMiniLayer()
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
            if(!_loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               addr191:
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(null);
                  }
               }
               if(_watcherSetupUtil == null)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        addr159:
                        §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_miniLayer_ui_ImprovementEquipMiniLayerWatcherSetupUtil");
                        if(_loc4_ || _loc3_)
                        {
                           addr171:
                           §§push(§§newactivation());
                           if(_loc3_ && Boolean(this))
                           {
                           }
                           addr265:
                           §§pop().§§slot[4] = 0;
                           addr268:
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
                                       if(_loc3_ && _loc2_)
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
                                             if(!(_loc4_ || _loc3_))
                                             {
                                                continue loop2;
                                             }
                                          }
                                          §§push(§§newactivation());
                                          if(_loc4_ || _loc1_)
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
                        addr256:
                        this.mxmlContentFactory = new DeferredInstanceFromFunction(this._ImprovementEquipMiniLayer_Array1_c);
                        if(_loc3_)
                        {
                        }
                        §§goto(addr268);
                     }
                  }
                  addr264:
                  §§goto(addr265);
                  §§push(§§newactivation());
               }
               _watcherSetupUtil.setup(this,function(param1:String):*
               {
                  return target[param1];
               },function(param1:String):*
               {
                  return ImprovementEquipMiniLayer[param1];
               },bindings,watchers);
               if(!_loc3_)
               {
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(_loc4_ || _loc1_)
                  {
                     addr224:
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc4_)
                     {
                        addr241:
                        this.width = 540;
                        if(!_loc3_)
                        {
                           addr246:
                           this.height = 313;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     §§goto(addr264);
                  }
                  this.showAttentionSign = true;
                  if(_loc4_)
                  {
                  }
                  §§goto(addr265);
               }
               §§goto(addr256);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_ || _loc3_)
                  {
                  }
                  §§goto(addr264);
               }
            }
            this.mx_internal::_bindingsByDestination = {};
            if(!_loc3_)
            {
               this.mx_internal::_bindingsBeginWithWord = {};
               if(!(_loc3_ && _loc1_))
               {
                  super();
                  if(_loc4_ || _loc1_)
                  {
                     mx_internal::_document = this;
                     if(_loc4_ || _loc2_)
                     {
                        §§push(§§newactivation());
                        if(!(_loc3_ && _loc3_))
                        {
                           §§pop().§§slot[1] = this._ImprovementEquipMiniLayer_bindingsSetup();
                           if(_loc3_)
                           {
                           }
                           §§goto(addr224);
                        }
                     }
                     §§goto(addr191);
                  }
                  §§push(§§newactivation());
                  if(_loc4_ || Boolean(this))
                  {
                     §§pop().§§slot[2] = [];
                     if(!(_loc3_ && _loc1_))
                     {
                        §§push(§§newactivation());
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        §§goto(addr159);
                     }
                     §§goto(addr241);
                  }
                  §§pop().§§slot[3] = this;
                  if(_loc4_)
                  {
                     §§goto(addr191);
                  }
                  §§goto(addr246);
               }
               §§goto(addr264);
            }
            §§goto(addr171);
         }
         §§pop().§§slot[5]["init"](null);
         if(!_loc3_)
         {
            §§goto(addr191);
         }
         §§goto(addr241);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            ImprovementEquipMiniLayer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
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
               this.__moduleFactoryInitialized = true;
            }
            return;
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
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ImprovementInfoMiniLayerComponentVo = null;
         if(_loc2_ || Boolean(_loc1_))
         {
            super.commitProperties();
            if(_loc2_)
            {
               title = ResourceManager.getInstance().getString(String("rcl.miniLayer.hip"),String("rcl.miniLayer.hip.equip.title.capital"));
               if(_loc3_ && _loc2_)
               {
               }
            }
            §§goto(addr165);
         }
         this.flavourText.text = ResourceManager.getInstance().getString(String("rcl.miniLayer.hip"),String("rcl.miniLayer.hip.equip.flavour"));
         if(_loc2_ || Boolean(this))
         {
            §§push(this.equipButton);
            if(_loc2_ || Boolean(_loc1_))
            {
               §§push(ResourceManager.getInstance());
               if(!(_loc3_ && _loc2_))
               {
                  §§push(§§pop().getString(String("rcl.miniLayer.hip"),String("rcl.miniLayer.hip.equip.btn.equip.capital")));
                  if(!_loc3_)
                  {
                     §§pop().label = §§pop();
                     §§goto(addr147);
                  }
                  addr117:
                  §§pop().toolTip = §§pop();
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr165);
               }
               addr110:
               §§goto(addr117);
               §§push(§§pop().getString(String("rcl.miniLayer.hip"),String("rcl.miniLayer.hip.equip.btn.equip.tooltip")));
            }
            §§goto(addr110);
            §§push(ResourceManager.getInstance());
         }
         §§push(Boolean(this._data));
         if(_loc2_ || Boolean(this))
         {
            if(§§pop())
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§pop();
                  if(_loc2_)
                  {
                     §§goto(addr147);
                  }
                  §§goto(addr165);
               }
            }
            addr147:
            if(_loc2_ || Boolean(_loc1_))
            {
               §§push(this.equipButton);
            }
            §§push(this._isDirty);
            if(_loc2_ || _loc2_)
            {
               addr156:
               §§push(§§pop());
            }
            if(§§pop())
            {
               if(_loc2_ || _loc3_)
               {
                  addr165:
                  this._isDirty = false;
                  §§goto(addr168);
               }
               addr168:
               _loc1_ = new ImprovementInfoMiniLayerComponentVo();
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.state = ImprovementInfoMiniLayerComponentVo.STATE_NEW;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr203);
               }
               _loc1_.improvementVo = this._data.improvementVo;
               if(!_loc3_)
               {
                  this.infoComponent.data = _loc1_;
               }
               §§goto(addr203);
            }
            addr203:
            return;
         }
         §§goto(addr156);
      }
      
      public function set data(param1:ImprovementMiniLayerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_)
               {
                  this._data = param1;
                  if(!_loc3_)
                  {
                     this._isDirty = true;
                     if(_loc3_)
                     {
                     }
                  }
                  invalidateProperties();
               }
            }
         }
      }
      
      private function handleEquip() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            dispatchEvent(new Event(EQUIP_IMPROVEMENT,true));
         }
      }
      
      private function _ImprovementEquipMiniLayer_Array1_c() : Array
      {
         return [this._ImprovementEquipMiniLayer_VGroup1_c(),this._ImprovementEquipMiniLayer_UiInfolayerAlignmentLine1_i()];
      }
      
      private function _ImprovementEquipMiniLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr92);
            }
            _loc1_.horizontalAlign = "center";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.verticalAlign = "top";
               if(_loc2_)
               {
               }
            }
            §§goto(addr92);
         }
         _loc1_.gap = -11;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._ImprovementEquipMiniLayer_HGroup1_c(),this._ImprovementEquipMiniLayer_ImprovementInfoMiniLayerComponent1_i(),this._ImprovementEquipMiniLayer_Group1_c(),this._ImprovementEquipMiniLayer_HGroup2_c()];
            if(_loc2_)
            {
            }
            §§goto(addr97);
         }
         addr92:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr97:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementEquipMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 90;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.height = 50;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(!_loc3_)
                     {
                        _loc1_.mxmlContent = [this._ImprovementEquipMiniLayer_LocaLabel1_i()];
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr93);
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr93);
            }
         }
         _loc1_.document = this;
         addr93:
         return _loc1_;
      }
      
      private function _ImprovementEquipMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.styleName = "miniLayerFlavourText";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc2_)
                  {
                  }
               }
               addr83:
               this.flavourText = _loc1_;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr99);
            }
            §§goto(addr93);
         }
         _loc1_.id = "flavourText";
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               addr93:
               BindingManager.executeBindings(this,"flavourText",this.flavourText);
               addr99:
               return _loc1_;
            }
         }
         §§goto(addr83);
      }
      
      private function _ImprovementEquipMiniLayer_ImprovementInfoMiniLayerComponent1_i() : ImprovementInfoMiniLayerComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ImprovementInfoMiniLayerComponent = new ImprovementInfoMiniLayerComponent();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.id = "infoComponent";
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr75);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               addr69:
               BindingManager.executeBindings(this,"infoComponent",this.infoComponent);
            }
            §§goto(addr75);
         }
         this.infoComponent = _loc1_;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr69);
         }
         addr75:
         return _loc1_;
      }
      
      private function _ImprovementEquipMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.height = 16;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr49);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr49:
         return _loc1_;
      }
      
      private function _ImprovementEquipMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.gap = 14;
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.mxmlContent = [this._ImprovementEquipMiniLayer_MultistateButton1_i()];
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr79);
         }
         _loc1_.document = this;
         addr79:
         return _loc1_;
      }
      
      private function _ImprovementEquipMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.width = 204;
            if(_loc3_)
            {
               _loc1_.styleName = "confirm";
               if(_loc3_)
               {
                  _loc1_.imageNameLeft = "icon_check";
                  if(_loc3_)
                  {
                     _loc1_.libNameLeft = "gui_popups_miniLayer";
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr102);
               }
               §§goto(addr86);
            }
            _loc1_.addEventListener("click",this.__equipButton_click);
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.id = "equipButton";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr86);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               addr86:
               _loc1_.document = this;
               if(_loc3_)
               {
                  addr91:
                  this.equipButton = _loc1_;
                  if(_loc3_)
                  {
                     addr96:
                     BindingManager.executeBindings(this,"equipButton",this.equipButton);
                  }
               }
               addr102:
               return _loc1_;
            }
            §§goto(addr96);
         }
         §§goto(addr91);
      }
      
      public function __equipButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleEquip();
         }
      }
      
      private function _ImprovementEquipMiniLayer_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc3_)
         {
            _loc1_.left = 60;
            if(_loc3_)
            {
               _loc1_.top = 58;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.right = 315;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.id = "uiInfolayerAlignmentLine";
                     if(!(_loc2_ && _loc3_))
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
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               this.uiInfolayerAlignmentLine = _loc1_;
               if(_loc3_ || Boolean(this))
               {
               }
            }
            BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
         }
         return _loc1_;
      }
      
      private function _ImprovementEquipMiniLayer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc2_))
         {
            §§pop().§§slot[1] = [];
            if(_loc3_)
            {
               §§goto(addr78);
            }
            addr78:
            §§push(§§newactivation());
            if(!_loc2_)
            {
               §§push(§§pop().§§slot[1]);
               if(_loc3_)
               {
                  §§push(0);
                  if(_loc3_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():uint
                     {
                        return UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP;
                     },null,"uiInfolayerAlignmentLine.alignment");
                     if(_loc3_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr70:
                  §§pop()[§§pop()] = new Binding(this,function():uint
                  {
                     return ImprovementEquipMiniLayerMediator.LINE_ID_0;
                  },null,"uiInfolayerAlignmentLine.lineId");
               }
               addr69:
               §§goto(addr70);
               §§push(1);
            }
            return §§pop().§§slot[1];
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_)
         {
            §§goto(addr69);
         }
         §§goto(addr78);
      }
      
      [Bindable(event="propertyChange")]
      public function get equipButton() : MultistateButton
      {
         return this._1924622462equipButton;
      }
      
      public function set equipButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1924622462equipButton;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1924622462equipButton = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"equipButton",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._800887486flavourText;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._800887486flavourText = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoComponent() : ImprovementInfoMiniLayerComponent
      {
         return this._2062861329infoComponent;
      }
      
      public function set infoComponent(param1:ImprovementInfoMiniLayerComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2062861329infoComponent;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._2062861329infoComponent = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoComponent",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine() : UiInfolayerAlignmentLine
      {
         return this._1218573432uiInfolayerAlignmentLine;
      }
      
      public function set uiInfolayerAlignmentLine(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1218573432uiInfolayerAlignmentLine;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1218573432uiInfolayerAlignmentLine = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr55);
               }
            }
         }
         addr63:
      }
   }
}

