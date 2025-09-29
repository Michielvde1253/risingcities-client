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
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.miniLayer.vo.ImprovementInfoMiniLayerComponentVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.ImprovementMiniLayerVo;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.miniLayer.ImprovementExpiredMiniLayerMediator;
   import net.bigpoint.cityrama.view.miniLayer.components.ImprovementInfoMiniLayerComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class ImprovementExpiredMiniLayer extends MiniLayerWindow implements IBindingClient
   {
      public static const OPEN_TREASURY:String = "OPEN_TREASURY";
      
      public static const RENEW_IMPROVEMENT:String = "RENEW_IMPROVEMENT";
      
      public static const REMOVE_IMPROVEMENT:String = "REMOVE_IMPROVEMENT";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc1_)
      {
         OPEN_TREASURY = "OPEN_TREASURY";
         if(_loc1_ || _loc1_)
         {
            RENEW_IMPROVEMENT = "RENEW_IMPROVEMENT";
            if(_loc1_)
            {
               REMOVE_IMPROVEMENT = "REMOVE_IMPROVEMENT";
               if(_loc1_)
               {
               }
            }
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
      
      private var _1245745987deleteButton:MultistateButton;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _2062861329infoComponent:ImprovementInfoMiniLayerComponent;
      
      private var _1851539487renewButton:MultistateButton;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ImprovementMiniLayerVo;
      
      private var _isDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ImprovementExpiredMiniLayer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc4_)
         {
            §§push(null);
            if(_loc3_ || _loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc3_ || _loc2_)
               {
                  addr125:
                  §§push(§§newactivation());
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[2] = [];
                  if(_loc3_ || _loc2_)
                  {
                     §§push(§§newactivation());
                     if(!_loc4_)
                     {
                        §§pop().§§slot[3] = this;
                        if(_loc3_)
                        {
                           addr143:
                           if(_watcherSetupUtil == null)
                           {
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 addr153:
                                 §§push(§§newactivation());
                                 if(!(_loc4_ && _loc2_))
                                 {
                                    addr161:
                                    §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_miniLayer_ui_ImprovementExpiredMiniLayerWatcherSetupUtil");
                                    if(_loc3_)
                                    {
                                    }
                                 }
                              }
                              addr260:
                              this.showAttentionSign = true;
                              if(_loc3_ || _loc3_)
                              {
                                 addr270:
                                 this.mxmlContentFactory = new DeferredInstanceFromFunction(this._ImprovementExpiredMiniLayer_Array1_c);
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                           addr195:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return ImprovementExpiredMiniLayer[param1];
                           },bindings,watchers);
                           if(_loc3_ || _loc2_)
                           {
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(_loc3_)
                              {
                                 mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                 if(!_loc4_)
                                 {
                                    this.width = 540;
                                    if(_loc3_ || _loc2_)
                                    {
                                    }
                                    §§goto(addr260);
                                 }
                              }
                           }
                           this.height = 313;
                           if(_loc3_)
                           {
                              §§goto(addr260);
                           }
                        }
                        addr294:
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
                                    if(!(_loc3_ || _loc3_))
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§push(§§pop().§§slot[4]);
                                       if(!(_loc4_ && _loc1_))
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(!(_loc4_ && _loc2_))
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
                  §§push(§§newactivation());
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr291:
                  §§pop().§§slot[4] = 0;
                  §§goto(addr294);
               }
               addr278:
               this.addEventListener("creationComplete",this.___ImprovementExpiredMiniLayer_MiniLayerWindow1_creationComplete);
               if(!(_loc4_ && _loc1_))
               {
                  addr290:
                  §§goto(addr291);
                  §§push(§§newactivation());
               }
               §§goto(addr294);
            }
            §§pop().§§slot[5] = §§pop();
            if(!_loc4_)
            {
               this.mx_internal::_bindings = [];
               if(_loc3_ || _loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!(_loc4_ && Boolean(this)))
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc4_ && _loc2_)
                        {
                        }
                        §§goto(addr278);
                     }
                     §§goto(addr290);
                  }
                  §§goto(addr153);
               }
               §§goto(addr195);
            }
            super();
            if(_loc3_)
            {
               mx_internal::_document = this;
               if(_loc3_ || _loc2_)
               {
                  §§push(§§newactivation());
                  if(_loc3_ || _loc2_)
                  {
                     §§pop().§§slot[1] = this._ImprovementExpiredMiniLayer_bindingsSetup();
                     if(_loc3_ || _loc3_)
                     {
                        §§push(§§newactivation());
                        if(!_loc4_)
                        {
                           §§goto(addr125);
                        }
                        §§goto(addr161);
                     }
                  }
                  §§goto(addr125);
               }
               §§goto(addr294);
            }
            §§goto(addr143);
         }
         §§pop().§§slot[5]["init"](null);
         if(!_loc4_)
         {
            §§goto(addr143);
         }
         §§goto(addr270);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            ImprovementExpiredMiniLayer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && Boolean(this)))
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
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            title = LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.expired.title.capital");
            if(_loc3_ || Boolean(param1))
            {
               this.flavourText.text = LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.expired.flavour");
               if(!(_loc2_ && Boolean(param1)))
               {
                  §§push(this.renewButton);
                  if(_loc3_ || Boolean(param1))
                  {
                     §§push(LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.replace.expired.btn.renew.capital"));
                     if(!(_loc2_ && _loc3_))
                     {
                        §§pop().label = §§pop();
                        if(_loc2_)
                        {
                        }
                        §§goto(addr124);
                     }
                     §§goto(addr84);
                  }
                  addr80:
                  addr84:
                  §§pop().toolTip = §§pop();
                  if(_loc2_)
                  {
                  }
                  this.deleteButton.toolTip = LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.expired.btn.remove.tooltip");
                  addr124:
                  return;
                  §§push(LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.replace.expired.btn.renew.tooltip"));
               }
            }
            §§goto(addr80);
            §§push(this.renewButton);
         }
         §§push(this.deleteButton);
         if(!(_loc2_ && Boolean(param1)))
         {
            §§push(LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.expired.btn.remove.capital"));
            if(_loc3_ || Boolean(param1))
            {
               §§pop().label = §§pop();
               if(!_loc2_)
               {
                  §§goto(addr84);
               }
               §§goto(addr124);
            }
         }
         §§goto(addr84);
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ImprovementInfoMiniLayerComponentVo = null;
         if(_loc2_ || _loc3_)
         {
            super.commitProperties();
            if(!_loc3_)
            {
               §§push(this._data);
               if(_loc2_)
               {
                  §§push(§§pop());
                  if(_loc2_ || _loc2_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_ || Boolean(this))
                        {
                           §§pop();
                           if(!(_loc3_ && Boolean(_loc1_)))
                           {
                              §§push(this._isDirty);
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§push(§§pop());
                                 if(_loc2_ || _loc3_)
                                 {
                                 }
                              }
                           }
                        }
                     }
                     if(§§pop())
                     {
                        addr112:
                        if(_loc2_)
                        {
                           this._isDirty = false;
                           if(_loc3_)
                           {
                           }
                           addr158:
                           §§push(this._data);
                        }
                        §§push(this.renewButton);
                        if(!(_loc3_ && _loc2_))
                        {
                           addr121:
                           §§push(this._data);
                           if(!_loc3_)
                           {
                              addr129:
                              §§push(§§pop().renewalAffordable);
                              if(!_loc3_)
                              {
                                 §§push(!§§pop());
                              }
                              §§pop().showPlus = §§pop();
                              if(_loc2_ || Boolean(_loc1_))
                              {
                                 §§push(this.renewButton);
                                 if(_loc2_ || Boolean(_loc1_))
                                 {
                                    §§push(this._data);
                                 }
                              }
                              §§goto(addr158);
                           }
                           §§pop().priceToConfirm = §§pop().improvementVo.renewalPrice;
                           if(_loc2_ || _loc2_)
                           {
                              §§goto(addr158);
                           }
                        }
                        addr171:
                        §§pop().addEventListener(MouseEvent.MOUSE_OVER,this.onRenewRollOver);
                        addr176:
                        _loc1_ = new ImprovementInfoMiniLayerComponentVo();
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           _loc1_.state = ImprovementInfoMiniLayerComponentVo.STATE_EXPIRED;
                           if(_loc2_)
                           {
                              _loc1_.improvementVo = this._data.improvementVo;
                              if(!_loc3_)
                              {
                                 this.infoComponent.data = _loc1_;
                              }
                           }
                        }
                     }
                     return;
                  }
                  addr161:
                  if(§§pop())
                  {
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr176);
               }
               §§goto(addr161);
               §§push(§§pop().renewalAffordable);
            }
            §§goto(addr171);
            §§push(this.renewButton);
         }
         §§push(this.renewButton);
         if(!_loc3_)
         {
            §§push(this._data);
            if(_loc2_ || Boolean(this))
            {
               §§push(§§pop().renewalAffordable);
               if(_loc2_ || _loc3_)
               {
                  §§pop().showSparkle = §§pop();
                  if(!_loc3_)
                  {
                     §§goto(addr112);
                  }
                  §§goto(addr158);
               }
            }
            §§goto(addr129);
         }
         §§goto(addr121);
      }
      
      private function onRenewRollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this.renewButton);
            if(!(_loc2_ && Boolean(this)))
            {
               §§pop().removeEventListener(MouseEvent.MOUSE_OVER,this.onRenewRollOver);
               if(_loc3_)
               {
                  §§push(this.renewButton);
                  if(_loc3_ || _loc3_)
                  {
                     §§pop().addEventListener(MouseEvent.MOUSE_OUT,this.onRenewRollOut);
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr76);
                  }
               }
            }
            §§goto(addr69);
         }
         addr69:
         §§pop().label = LocaUtils.getThousendSeperatedNumber(this._data.improvementVo.renewalPrice);
         addr76:
         this.renewButton;
      }
      
      private function onRenewRollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            §§push(this.renewButton);
            if(_loc3_ || _loc3_)
            {
               §§pop().removeEventListener(MouseEvent.MOUSE_OUT,this.onRenewRollOut);
               if(_loc3_)
               {
               }
               §§goto(addr74);
            }
            §§goto(addr60);
         }
         §§push(this.renewButton);
         if(_loc3_ || _loc3_)
         {
            addr60:
            §§pop().addEventListener(MouseEvent.MOUSE_OVER,this.onRenewRollOver);
            if(_loc3_)
            {
               addr69:
               this.renewButton.label = LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.replace.expired.btn.renew.capital");
            }
            addr74:
            return;
         }
         §§goto(addr69);
      }
      
      public function set data(param1:ImprovementMiniLayerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._data = param1;
            if(_loc2_)
            {
               this._isDirty = true;
               if(_loc2_ || _loc3_)
               {
                  invalidateProperties();
               }
            }
         }
      }
      
      private function handleRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            dispatchEvent(new Event(REMOVE_IMPROVEMENT,true,true));
         }
      }
      
      private function handleRenew() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this.renewButton.showPlus)
            {
               if(_loc1_ || Boolean(this))
               {
                  dispatchEvent(new Event(OPEN_TREASURY,true,true));
                  if(_loc2_ && _loc1_)
                  {
                  }
               }
            }
            else
            {
               dispatchEvent(new Event(RENEW_IMPROVEMENT,true,true));
            }
         }
      }
      
      private function _ImprovementExpiredMiniLayer_Array1_c() : Array
      {
         return [this._ImprovementExpiredMiniLayer_VGroup1_c(),this._ImprovementExpiredMiniLayer_UiInfolayerAlignmentLine1_i()];
      }
      
      private function _ImprovementExpiredMiniLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr94);
            }
            §§goto(addr46);
         }
         _loc1_.horizontalAlign = "center";
         if(!_loc3_)
         {
            addr46:
            _loc1_.verticalAlign = "top";
            if(_loc2_ || _loc3_)
            {
               _loc1_.gap = -11;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._ImprovementExpiredMiniLayer_HGroup1_c(),this._ImprovementExpiredMiniLayer_ImprovementInfoMiniLayerComponent1_i(),this._ImprovementExpiredMiniLayer_Group1_c(),this._ImprovementExpiredMiniLayer_HGroup2_c()];
                  addr61:
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr94);
               }
            }
            _loc1_.document = this;
            addr94:
            return _loc1_;
         }
         §§goto(addr61);
      }
      
      private function _ImprovementExpiredMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 90;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr51);
         }
         _loc1_.height = 50;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               addr51:
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  addr63:
                  _loc1_.mxmlContent = [this._ImprovementExpiredMiniLayer_LocaLabel1_i()];
                  if(_loc2_)
                  {
                     addr70:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
               }
               return _loc1_;
            }
            §§goto(addr63);
         }
         §§goto(addr70);
      }
      
      private function _ImprovementExpiredMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.styleName = "miniLayerFlavourText";
               if(_loc2_)
               {
               }
            }
            §§goto(addr74);
         }
         _loc1_.maxDisplayedLines = 2;
         if(_loc3_)
         {
            _loc1_.id = "flavourText";
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr84);
               }
               §§goto(addr74);
            }
         }
         addr74:
         this.flavourText = _loc1_;
         if(_loc3_ || _loc3_)
         {
            addr84:
            BindingManager.executeBindings(this,"flavourText",this.flavourText);
         }
         return _loc1_;
      }
      
      private function _ImprovementExpiredMiniLayer_ImprovementInfoMiniLayerComponent1_i() : ImprovementInfoMiniLayerComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ImprovementInfoMiniLayerComponent = new ImprovementInfoMiniLayerComponent();
         if(!_loc2_)
         {
            _loc1_.id = "infoComponent";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               this.infoComponent = _loc1_;
               if(_loc3_ || Boolean(this))
               {
                  BindingManager.executeBindings(this,"infoComponent",this.infoComponent);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementExpiredMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.height = 16;
            if(_loc3_)
            {
            }
            §§goto(addr49);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.document = this;
            }
         }
         addr49:
         return _loc1_;
      }
      
      private function _ImprovementExpiredMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.gap = 14;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr78:
                  _loc1_.document = this;
               }
               §§goto(addr81);
            }
            _loc1_.mxmlContent = [this._ImprovementExpiredMiniLayer_MultistateButton1_i(),this._ImprovementExpiredMiniLayer_MultistateButton2_i()];
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr78);
            }
         }
         addr81:
         return _loc1_;
      }
      
      private function _ImprovementExpiredMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc2_)
         {
            _loc1_.width = 204;
            if(_loc3_ || _loc3_)
            {
               _loc1_.useConfirmation = true;
               if(_loc3_ || _loc3_)
               {
               }
            }
            _loc1_.imageNameLeft = "dd_button_icon";
            if(_loc3_ || _loc2_)
            {
               _loc1_.libNameLeft = "gui_resources_icons";
               if(!_loc2_)
               {
                  _loc1_.addEventListener("click",this.__renewButton_click);
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.id = "renewButton";
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
            }
            this.renewButton = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr112);
         }
         BindingManager.executeBindings(this,"renewButton",this.renewButton);
         addr112:
         return _loc1_;
      }
      
      public function __renewButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleRenew();
         }
      }
      
      private function _ImprovementExpiredMiniLayer_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.width = 204;
            if(!_loc2_)
            {
               _loc1_.imageNameLeft = "icon_cancel";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.libNameLeft = "gui_popups_miniLayer";
                  if(_loc3_)
                  {
                     _loc1_.styleName = "abort";
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.addEventListener("click",this.__deleteButton_click);
                        if(_loc2_)
                        {
                        }
                        §§goto(addr112);
                     }
                  }
                  addr101:
                  this.deleteButton = _loc1_;
                  if(!_loc2_)
                  {
                     BindingManager.executeBindings(this,"deleteButton",this.deleteButton);
                  }
                  §§goto(addr112);
               }
               _loc1_.id = "deleteButton";
               if(_loc3_)
               {
               }
               §§goto(addr112);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
               }
            }
            addr112:
            return _loc1_;
         }
         §§goto(addr101);
      }
      
      public function __deleteButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleRemove();
         }
      }
      
      private function _ImprovementExpiredMiniLayer_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc3_)
         {
            _loc1_.left = 60;
            if(_loc3_ || _loc2_)
            {
               _loc1_.top = 58;
               if(_loc3_)
               {
                  _loc1_.right = 315;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.id = "uiInfolayerAlignmentLine";
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr89:
                     BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
                  }
               }
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr95);
         }
         this.uiInfolayerAlignmentLine = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr89);
         }
         addr95:
         return _loc1_;
      }
      
      public function ___ImprovementExpiredMiniLayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.handleCreationComplete(param1);
         }
      }
      
      private function _ImprovementExpiredMiniLayer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_)
            {
               §§push(§§newactivation());
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr89);
            }
            §§goto(addr68);
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc2_)
         {
            §§push(0);
            if(!_loc2_)
            {
               §§pop()[§§pop()] = new Binding(this,function():uint
               {
                  return UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP;
               },null,"uiInfolayerAlignmentLine.alignment");
               if(_loc3_ || _loc3_)
               {
                  addr68:
                  §§push(§§newactivation());
                  if(_loc3_ || _loc3_)
                  {
                     §§push(§§pop().§§slot[1]);
                     if(!_loc2_)
                     {
                        addr80:
                        §§pop()[1] = new Binding(this,function():uint
                        {
                           return ImprovementExpiredMiniLayerMediator.LINE_ID_0;
                        },null,"uiInfolayerAlignmentLine.lineId");
                        addr87:
                        §§push(§§newactivation());
                     }
                  }
                  §§goto(addr89);
               }
               §§goto(addr87);
            }
            §§goto(addr80);
         }
         addr89:
         return §§pop().§§slot[1];
      }
      
      [Bindable(event="propertyChange")]
      public function get deleteButton() : MultistateButton
      {
         return this._1245745987deleteButton;
      }
      
      public function set deleteButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1245745987deleteButton;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr63);
         }
         this._1245745987deleteButton = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"deleteButton",_loc2_,param1));
               }
            }
         }
         addr63:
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
               if(_loc3_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._800887486flavourText = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr62:
            return;
         }
         §§goto(addr54);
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._2062861329infoComponent = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoComponent",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get renewButton() : MultistateButton
      {
         return this._1851539487renewButton;
      }
      
      public function set renewButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1851539487renewButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1851539487renewButton = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"renewButton",_loc2_,param1));
               }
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
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
            }
         }
      }
   }
}

