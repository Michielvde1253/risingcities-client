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
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.miniLayer.ImprovementClickInfoMiniLayerMediator;
   import net.bigpoint.cityrama.view.miniLayer.components.ImprovementInfoMiniLayerComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class ImprovementClickInfoMiniLayer extends MiniLayerWindow implements IBindingClient
   {
      public static const FEATURE_IMPROVEMENT:String = "FEATURE_IMPROVEMENT";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || ImprovementClickInfoMiniLayer)
      {
         FEATURE_IMPROVEMENT = "FEATURE_IMPROVEMENT";
         if(_loc2_ || ImprovementClickInfoMiniLayer)
         {
            _skinParts = {
               "moveArea":false,
               "sparkle":false,
               "closeButton":false,
               "controlBarGroup":false,
               "attentionSign":false,
               "contentGroup":false,
               "titleDisplay":false
            };
         }
      }
      
      private var _1905467180featureScreenButton:DynamicImageButton;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _2062861329infoComponent:ImprovementInfoMiniLayerComponent;
      
      private var _1641788370okButton:MultistateButton;
      
      private var _1339123498removeButton:MultistateButton;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ImprovementMiniLayerVo;
      
      private var _isDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ImprovementClickInfoMiniLayer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_ || _loc3_)
         {
            §§push(null);
            if(!_loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc4_)
               {
                  addr147:
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_miniLayer_ui_ImprovementClickInfoMiniLayerWatcherSetupUtil");
                  if(_loc4_)
                  {
                     addr161:
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        addr164:
                        §§pop().§§slot[5]["init"](null);
                        if(_loc4_ || _loc2_)
                        {
                           addr181:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return ImprovementClickInfoMiniLayer[param1];
                           },bindings,watchers);
                           if(_loc4_)
                           {
                           }
                           addr214:
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(_loc4_)
                           {
                              addr231:
                              this.width = 540;
                              if(_loc3_ && _loc1_)
                              {
                              }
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
                                       while(true)
                                       {
                                          if(§§pop() < §§pop().§§slot[1].length)
                                          {
                                             Binding(bindings[i]).execute();
                                             if(!_loc4_)
                                             {
                                                break;
                                             }
                                             §§push(§§newactivation());
                                             if(!_loc4_)
                                             {
                                                continue loop1;
                                             }
                                             §§push(§§pop().§§slot[4]);
                                             if(_loc4_ || Boolean(this))
                                             {
                                                §§push(uint(§§pop() + 1));
                                                if(!(_loc4_ || _loc2_))
                                                {
                                                   continue loop2;
                                                }
                                             }
                                             §§push(§§newactivation());
                                             if(!(_loc4_ || _loc3_))
                                             {
                                                continue;
                                             }
                                             §§pop().§§slot[4] = §§pop();
                                             if(!_loc3_)
                                             {
                                                break;
                                             }
                                          }
                                          return;
                                       }
                                       continue loop0;
                                    }
                                 }
                              }
                           }
                           this.showAttentionSign = true;
                           if(!_loc3_)
                           {
                              addr256:
                              this.mxmlContentFactory = new DeferredInstanceFromFunction(this._ImprovementClickInfoMiniLayer_Array1_c);
                              if(_loc4_)
                              {
                                 §§push(§§newactivation());
                              }
                           }
                           §§goto(addr268);
                        }
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc4_ || _loc3_)
                        {
                        }
                        §§goto(addr214);
                     }
                  }
                  this.height = 313;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr214);
                  }
                  §§goto(addr268);
               }
               addr61:
               this.mx_internal::_bindingsBeginWithWord = {};
               if(_loc4_)
               {
                  super();
                  if(_loc4_ || _loc1_)
                  {
                     mx_internal::_document = this;
                     if(!(_loc3_ && _loc1_))
                     {
                        §§push(§§newactivation());
                        if(!(_loc3_ && _loc3_))
                        {
                           §§pop().§§slot[1] = this._ImprovementClickInfoMiniLayer_bindingsSetup();
                           if(_loc4_)
                           {
                           }
                           addr129:
                           if(_watcherSetupUtil == null)
                           {
                              if(!(_loc3_ && _loc1_))
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    §§goto(addr147);
                                 }
                              }
                              §§goto(addr256);
                           }
                           §§goto(addr181);
                        }
                        §§goto(addr164);
                     }
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        §§pop().§§slot[2] = [];
                        if(!_loc3_)
                        {
                           addr111:
                           §§push(§§newactivation());
                           if(!(_loc3_ && _loc3_))
                           {
                              §§pop().§§slot[3] = this;
                              if(_loc4_ || _loc3_)
                              {
                                 §§goto(addr129);
                              }
                           }
                        }
                        §§goto(addr161);
                     }
                     §§goto(addr164);
                  }
               }
               §§goto(addr231);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(!(_loc3_ && _loc1_))
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_)
                     {
                        §§goto(addr61);
                     }
                  }
                  §§goto(addr111);
               }
               §§goto(addr164);
            }
            §§goto(addr181);
         }
         §§pop().§§slot[4] = 0;
         §§goto(addr231);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            ImprovementClickInfoMiniLayer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ImprovementInfoMiniLayerComponentVo = null;
         if(_loc2_)
         {
            super.commitProperties();
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§push(Boolean(this._data));
               if(_loc2_ || _loc3_)
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§pop();
                        §§goto(addr62);
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     addr62:
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(this._isDirty);
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           §§push(§§pop());
                        }
                     }
                     this._isDirty = false;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr148);
                  }
                  addr97:
                  this.flavourText.text = ResourceManager.getInstance().getString(String("rcl.miniLayer.hip"),String("rcl.miniLayer.hip.info.flavour"));
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr138:
                     §§push(this.okButton);
                     if(_loc2_)
                     {
                        §§push(ResourceManager.getInstance());
                        if(!_loc3_)
                        {
                           §§push(§§pop().getString(String("rcl.miniLayer.hip"),String("rcl.miniLayer.hip.info.btn.ok.capital")));
                           if(!_loc3_)
                           {
                              §§pop().label = §§pop();
                              if(_loc3_)
                              {
                              }
                              addr148:
                              _loc1_ = new ImprovementInfoMiniLayerComponentVo();
                              if(_loc2_)
                              {
                                 _loc1_.state = ImprovementInfoMiniLayerComponentVo.STATE_RUNNING;
                                 if(!_loc3_)
                                 {
                                    _loc1_.currentTime = this._data.currentTime;
                                    if(_loc2_)
                                    {
                                       _loc1_.improvementVo = this._data.improvementVo;
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                    this.infoComponent.data = _loc1_;
                                    if(_loc2_)
                                    {
                                       this.featureScreenButton.toolTip = ResourceManager.getInstance().getString(String("rcl.miniLayer.hip"),String("rcl.miniLayer.hip.info.btn.feature.tooltip"));
                                    }
                                 }
                              }
                              return;
                           }
                           addr147:
                           §§pop().toolTip = §§pop();
                           §§goto(addr62);
                        }
                        addr140:
                        §§goto(addr147);
                        §§push(§§pop().getString(String("rcl.miniLayer.hip"),String("rcl.miniLayer.hip.info.btn.ok.tooltip")));
                     }
                     §§goto(addr140);
                     §§push(ResourceManager.getInstance());
                  }
               }
               §§goto(addr62);
            }
            addr136:
            §§goto(addr138);
            §§push(this.okButton);
         }
         title = ResourceManager.getInstance().getString(String("rcl.miniLayer.hip"),String("rcl.miniLayer.hip.info.title.capital"));
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr97);
         }
         §§goto(addr136);
      }
      
      private function handleOKClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            dispatchEvent(new Event(Event.CLOSE,true));
         }
      }
      
      private function handleRemoveClick() : void
      {
      }
      
      private function handleFeatureClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            dispatchEvent(new Event(FEATURE_IMPROVEMENT,true));
         }
      }
      
      public function set data(param1:ImprovementMiniLayerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc3_ && _loc2_))
               {
                  this._data = param1;
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr64);
         }
         this._isDirty = true;
         if(!(_loc3_ && _loc2_))
         {
            invalidateProperties();
         }
         addr64:
      }
      
      private function _ImprovementClickInfoMiniLayer_Array1_c() : Array
      {
         return [this._ImprovementClickInfoMiniLayer_VGroup1_c(),this._ImprovementClickInfoMiniLayer_DynamicImageButton1_i(),this._ImprovementClickInfoMiniLayer_UiInfolayerAlignmentLine1_i()];
      }
      
      private function _ImprovementClickInfoMiniLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            addr91:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr99);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_ || _loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || _loc2_)
            {
               _loc1_.verticalAlign = "top";
               if(_loc3_ && _loc2_)
               {
               }
            }
            _loc1_.gap = -11;
            if(_loc3_ && _loc2_)
            {
            }
            addr99:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._ImprovementClickInfoMiniLayer_HGroup1_c(),this._ImprovementClickInfoMiniLayer_ImprovementInfoMiniLayerComponent1_i(),this._ImprovementClickInfoMiniLayer_Group1_c(),this._ImprovementClickInfoMiniLayer_HGroup2_c()];
         if(_loc2_)
         {
         }
         §§goto(addr91);
      }
      
      private function _ImprovementClickInfoMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 90;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr75);
         }
         _loc1_.height = 50;
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr70);
         }
         _loc1_.horizontalAlign = "center";
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._ImprovementClickInfoMiniLayer_LocaLabel1_i()];
            if(_loc2_)
            {
               addr70:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr75);
                  }
               }
               §§goto(addr75);
            }
         }
         addr75:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ImprovementClickInfoMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.styleName = "miniLayerFlavourText";
               if(_loc3_)
               {
               }
               addr74:
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
                  addr84:
                  this.flavourText = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr95);
               }
            }
            BindingManager.executeBindings(this,"flavourText",this.flavourText);
            §§goto(addr95);
         }
         _loc1_.maxDisplayedLines = 2;
         if(!_loc2_)
         {
            _loc1_.id = "flavourText";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr74);
                  }
                  addr95:
                  return _loc1_;
               }
            }
         }
         §§goto(addr84);
      }
      
      private function _ImprovementClickInfoMiniLayer_ImprovementInfoMiniLayerComponent1_i() : ImprovementInfoMiniLayerComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ImprovementInfoMiniLayerComponent = new ImprovementInfoMiniLayerComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.id = "infoComponent";
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr69:
                     BindingManager.executeBindings(this,"infoComponent",this.infoComponent);
                  }
               }
               this.infoComponent = _loc1_;
               if(!_loc2_)
               {
                  §§goto(addr69);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementClickInfoMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 16;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr40);
            }
         }
         _loc1_.document = this;
         addr40:
         return _loc1_;
      }
      
      private function _ImprovementClickInfoMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr70);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._ImprovementClickInfoMiniLayer_MultistateButton1_i(),this._ImprovementClickInfoMiniLayer_MultistateButton2_i()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr70);
            }
         }
         _loc1_.document = this;
         addr70:
         return _loc1_;
      }
      
      private function _ImprovementClickInfoMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || _loc3_)
         {
            _loc1_.width = 204;
            if(!_loc3_)
            {
               _loc1_.styleName = "abort";
               if(!_loc3_)
               {
                  _loc1_.imageNameLeft = "icon_cancel";
                  if(_loc2_)
                  {
                     _loc1_.libNameLeft = "gui_popups_miniLayer";
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.includeInLayout = false;
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           _loc1_.visible = false;
                           if(!(_loc3_ && Boolean(_loc1_)))
                           {
                              _loc1_.addEventListener("click",this.__removeButton_click);
                              if(_loc3_)
                              {
                              }
                           }
                           _loc1_.id = "removeButton";
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                        §§goto(addr126);
                     }
                  }
               }
               §§goto(addr115);
            }
            _loc1_.document = this;
            if(_loc2_ || _loc2_)
            {
               addr115:
               this.removeButton = _loc1_;
               if(_loc3_)
               {
               }
            }
            §§goto(addr126);
         }
         BindingManager.executeBindings(this,"removeButton",this.removeButton);
         addr126:
         return _loc1_;
      }
      
      public function __removeButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleRemoveClick();
         }
      }
      
      private function _ImprovementClickInfoMiniLayer_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.width = 204;
            if(_loc2_)
            {
            }
            §§goto(addr76);
         }
         _loc1_.styleName = "confirm";
         if(!_loc3_)
         {
            _loc1_.addEventListener("click",this.__okButton_click);
            if(!_loc3_)
            {
               _loc1_.id = "okButton";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr70);
            }
            §§goto(addr65);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr65:
            this.okButton = _loc1_;
            if(_loc2_)
            {
               addr70:
               BindingManager.executeBindings(this,"okButton",this.okButton);
            }
            §§goto(addr76);
         }
         addr76:
         return _loc1_;
      }
      
      public function __okButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.handleOKClick();
         }
      }
      
      private function _ImprovementClickInfoMiniLayer_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc3_ || _loc3_)
            {
               _loc1_.right = 24;
               if(!_loc2_)
               {
                  _loc1_.top = 55;
                  if(_loc3_)
                  {
                     _loc1_.addEventListener("click",this.__featureScreenButton_click);
                     if(_loc3_)
                     {
                     }
                     addr64:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     addr91:
                     this.featureScreenButton = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr102);
               }
               _loc1_.document = this;
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr91);
               }
               §§goto(addr102);
            }
            BindingManager.executeBindings(this,"featureScreenButton",this.featureScreenButton);
            §§goto(addr102);
         }
         _loc1_.id = "featureScreenButton";
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr64);
         }
         addr102:
         return _loc1_;
      }
      
      public function __featureScreenButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.handleFeatureClick();
         }
      }
      
      private function _ImprovementClickInfoMiniLayer_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(!_loc3_)
         {
            _loc1_.left = 60;
            if(_loc2_ || _loc3_)
            {
               _loc1_.top = 58;
               if(_loc2_)
               {
                  _loc1_.right = 315;
                  if(_loc3_)
                  {
                  }
                  addr63:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr73);
               }
               §§goto(addr68);
            }
            §§goto(addr58);
         }
         _loc1_.id = "uiInfolayerAlignmentLine";
         if(_loc2_)
         {
            addr58:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr63);
            }
            addr68:
            this.uiInfolayerAlignmentLine = _loc1_;
            if(_loc2_)
            {
               §§goto(addr73);
            }
            addr73:
            BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      private function _ImprovementClickInfoMiniLayer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc3_ && Boolean(this)))
         {
            §§pop().§§slot[1] = [];
            if(_loc2_)
            {
               §§push(§§newactivation());
               if(!(_loc3_ && _loc3_))
               {
                  §§push(§§pop().§§slot[1]);
                  if(!_loc3_)
                  {
                     §§push(0);
                     if(_loc2_ || Boolean(this))
                     {
                        §§pop()[§§pop()] = new Binding(this,function():uint
                        {
                           return UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP;
                        },null,"uiInfolayerAlignmentLine.alignment");
                        if(!_loc3_)
                        {
                           §§push(§§newactivation());
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§push(§§pop().§§slot[1]);
                              if(_loc2_)
                              {
                                 §§push(1);
                              }
                           }
                        }
                     }
                     §§pop()[§§pop()] = new Binding(this,function():uint
                     {
                        return ImprovementClickInfoMiniLayerMediator.LINE_ID_0;
                     },null,"uiInfolayerAlignmentLine.lineId");
                  }
                  §§goto(addr93);
               }
            }
            §§push(§§newactivation());
         }
         addr93:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get featureScreenButton() : DynamicImageButton
      {
         return this._1905467180featureScreenButton;
      }
      
      public function set featureScreenButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1905467180featureScreenButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1905467180featureScreenButton = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"featureScreenButton",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._800887486flavourText = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoComponent() : ImprovementInfoMiniLayerComponent
      {
         return this._2062861329infoComponent;
      }
      
      public function set infoComponent(param1:ImprovementInfoMiniLayerComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2062861329infoComponent;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoComponent",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._2062861329infoComponent = param1;
         if(!_loc3_)
         {
            §§goto(addr54);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get okButton() : MultistateButton
      {
         return this._1641788370okButton;
      }
      
      public function set okButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1641788370okButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1641788370okButton = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"okButton",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get removeButton() : MultistateButton
      {
         return this._1339123498removeButton;
      }
      
      public function set removeButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1339123498removeButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._1339123498removeButton = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"removeButton",_loc2_,param1));
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine() : UiInfolayerAlignmentLine
      {
         return this._1218573432uiInfolayerAlignmentLine;
      }
      
      public function set uiInfolayerAlignmentLine(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1218573432uiInfolayerAlignmentLine;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
         addr67:
      }
   }
}

