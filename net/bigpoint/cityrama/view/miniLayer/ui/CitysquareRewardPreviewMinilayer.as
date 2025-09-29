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
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.resources.ResourceManager;
   import mx.styles.*;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.model.detailViews.vo.CitySquareRewardPreviewVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.RewardItemRenderer;
   import net.bigpoint.cityrama.view.miniLayer.components.skins.NextLevelUpRewardItemListSkin;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.List;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class CitysquareRewardPreviewMinilayer extends MiniLayerWindow implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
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
      
      private var _800887486flavourText:LocaLabel;
      
      private var _1641788370okButton:MultistateButton;
      
      private var _1440288096rewardItemList:List;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CitySquareRewardPreviewVo;
      
      private var _isDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function CitysquareRewardPreviewMinilayer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§push(null);
            if(!_loc4_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc4_ && _loc1_))
               {
                  addr103:
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[3] = this;
                  if(!_loc4_)
                  {
                     addr108:
                     if(_watcherSetupUtil == null)
                     {
                        if(!(_loc4_ && Boolean(this)))
                        {
                           addr266:
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                              addr121:
                              §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_miniLayer_ui_CitysquareRewardPreviewMinilayerWatcherSetupUtil");
                              if(_loc4_)
                              {
                              }
                              addr198:
                              mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                              if(_loc4_ && _loc3_)
                              {
                              }
                              addr245:
                              this.mxmlContentFactory = new DeferredInstanceFromFunction(this._CitysquareRewardPreviewMinilayer_Array1_c);
                              if(_loc3_)
                              {
                                 addr253:
                                 this.addEventListener("creationComplete",this.___CitysquareRewardPreviewMinilayer_MiniLayerWindow1_creationComplete);
                                 if(_loc3_ || Boolean(this))
                                 {
                                 }
                                 addr269:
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
                                             if(_loc3_)
                                             {
                                                §§push(§§pop().§§slot[4]);
                                                if(_loc3_ || _loc1_)
                                                {
                                                   §§push(uint(§§pop() + 1));
                                                   if(_loc3_)
                                                   {
                                                      §§push(§§newactivation());
                                                      if(_loc3_)
                                                      {
                                                         §§pop().§§slot[4] = §§pop();
                                                         if(!(_loc3_ || _loc2_))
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
                              §§push(§§newactivation());
                           }
                           §§pop().§§slot[4] = 0;
                           §§goto(addr269);
                        }
                        addr235:
                        this.showAttentionSign = false;
                        if(_loc4_ && Boolean(this))
                        {
                        }
                        §§goto(addr245);
                     }
                     addr160:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return CitysquareRewardPreviewMinilayer[param1];
                     },bindings,watchers);
                     if(!(_loc4_ && _loc1_))
                     {
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc4_ && _loc2_)
                        {
                        }
                     }
                     §§goto(addr198);
                  }
                  addr220:
                  this.width = 540;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     this.height = 313;
                     if(_loc3_)
                     {
                        §§goto(addr235);
                     }
                     §§goto(addr198);
                  }
                  §§goto(addr269);
               }
               §§push(§§newactivation());
               if(_loc3_ || _loc1_)
               {
                  addr136:
                  §§pop().§§slot[5]["init"](null);
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr160);
                  }
                  §§goto(addr269);
               }
               §§goto(addr266);
            }
            §§pop().§§slot[5] = §§pop();
            if(!_loc4_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_)
                  {
                  }
                  §§goto(addr269);
               }
               this.mx_internal::_bindingsByDestination = {};
               if(_loc3_)
               {
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(!_loc4_)
                  {
                     super();
                     if(_loc3_)
                     {
                        mx_internal::_document = this;
                        if(_loc3_ || _loc3_)
                        {
                        }
                        §§goto(addr266);
                     }
                     §§goto(addr108);
                  }
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§pop().§§slot[1] = this._CitysquareRewardPreviewMinilayer_bindingsSetup();
                     if(!_loc4_)
                     {
                        §§push(§§newactivation());
                        if(_loc4_ && _loc2_)
                        {
                        }
                     }
                     §§goto(addr235);
                  }
                  §§goto(addr136);
               }
               §§goto(addr220);
            }
            §§goto(addr253);
         }
         §§pop().§§slot[2] = [];
         if(!_loc4_)
         {
            §§push(§§newactivation());
            if(!_loc4_)
            {
               §§goto(addr103);
            }
         }
         §§goto(addr121);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            CitysquareRewardPreviewMinilayer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr31);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr31:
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
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.title = ResourceManager.getInstance().getString(String("rcl.citysquare.popup.mini.rewardpreview"),String("rcl.citysquare.popup.mini.rewardpreview.header"));
            if(_loc2_ || Boolean(this))
            {
               this.okButton.label = ResourceManager.getInstance().getString(String("rcl.citysquare.popup.mini.rewardpreview"),String("rcl.citysquare.popup.mini.rewardpreview.button.ok"));
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = null;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            super.commitProperties();
            if(_loc2_ || _loc2_)
            {
               §§push(Boolean(this._data));
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr61);
               }
               §§pop();
               if(!_loc3_)
               {
                  §§push(this._isDirty);
                  if(_loc2_)
                  {
                     §§push(§§pop());
                  }
                  §§goto(addr61);
               }
            }
            this._isDirty = false;
            if(_loc2_ || _loc2_)
            {
               §§push(ResourceManager.getInstance().getString(String("rcl.citysquare.popup.events"),String("rcl.citysquare.popup.events.challenge.header2")));
               if(_loc2_)
               {
                  §§push(§§pop());
               }
               _loc1_ = §§pop();
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr115);
         }
         this.flavourText.text = StringUtil.substitute(_loc1_,this._data.challengeNumber,this._data.totalChallenges);
         if(!_loc3_)
         {
            addr115:
            this.rewardItemList.dataProvider = this._data.rewardCollection;
            §§goto(addr61);
         }
         addr61:
         if(§§pop())
         {
            if(_loc3_)
            {
            }
         }
      }
      
      public function setData(param1:CitySquareRewardPreviewVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!_loc2_)
               {
                  this._isDirty = true;
                  if(!(_loc2_ && _loc3_))
                  {
                     this._data = param1;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        this.invalidateProperties();
                     }
                  }
               }
            }
         }
      }
      
      private function _CitysquareRewardPreviewMinilayer_Array1_c() : Array
      {
         return [this._CitysquareRewardPreviewMinilayer_VGroup1_c(),this._CitysquareRewardPreviewMinilayer_BriskImageDynaLib1_c()];
      }
      
      private function _CitysquareRewardPreviewMinilayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.paddingTop = 8;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.gap = -10;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr97);
               }
            }
            _loc1_.mxmlContent = [this._CitysquareRewardPreviewMinilayer_LocaLabel1_i(),this._CitysquareRewardPreviewMinilayer_Group1_c(),this._CitysquareRewardPreviewMinilayer_MultistateButton1_i()];
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               addr94:
               _loc1_.document = this;
               §§goto(addr97);
            }
         }
         addr97:
         return _loc1_;
      }
      
      private function _CitysquareRewardPreviewMinilayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.height = 50;
            if(_loc3_)
            {
            }
            §§goto(addr88);
         }
         _loc1_.percentWidth = 90;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(_loc2_ || _loc3_)
            {
               _loc1_.id = "flavourText";
               if(_loc2_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr88);
                  }
               }
               §§goto(addr88);
            }
         }
         this.flavourText = _loc1_;
         if(_loc2_)
         {
            §§goto(addr88);
         }
         addr88:
         BindingManager.executeBindings(this,"flavourText",this.flavourText);
         return _loc1_;
      }
      
      private function _CitysquareRewardPreviewMinilayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._CitysquareRewardPreviewMinilayer_List1_i(),this._CitysquareRewardPreviewMinilayer_UiInfolayerAlignmentLine1_i()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _CitysquareRewardPreviewMinilayer_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!_loc2_)
         {
            _loc1_.itemRenderer = this._CitysquareRewardPreviewMinilayer_ClassFactory1_c();
            if(!_loc2_)
            {
               _loc1_.width = 450;
               if(_loc3_)
               {
               }
               §§goto(addr71);
            }
            _loc1_.setStyle("skinClass",NextLevelUpRewardItemListSkin);
            if(_loc3_)
            {
               _loc1_.id = "rewardItemList";
               if(_loc3_)
               {
               }
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr76);
            }
            §§goto(addr71);
         }
         addr71:
         this.rewardItemList = _loc1_;
         if(_loc3_)
         {
            addr76:
            BindingManager.executeBindings(this,"rewardItemList",this.rewardItemList);
         }
         return _loc1_;
      }
      
      private function _CitysquareRewardPreviewMinilayer_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc2_)
         {
            _loc1_.generator = RewardItemRenderer;
         }
         return _loc1_;
      }
      
      private function _CitysquareRewardPreviewMinilayer_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.left = 0;
            if(_loc2_)
            {
               _loc1_.top = 70;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr56);
            }
            addr83:
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr88);
            }
            §§goto(addr98);
         }
         _loc1_.right = 0;
         if(!_loc3_)
         {
            _loc1_.lineId = 0;
            if(_loc2_)
            {
               §§goto(addr56);
            }
            §§goto(addr83);
         }
         addr56:
         _loc1_.id = "uiInfolayerAlignmentLine";
         if(_loc2_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc2_)
               {
               }
            }
            addr88:
            this.uiInfolayerAlignmentLine = _loc1_;
            if(!(_loc3_ && _loc3_))
            {
               addr98:
               BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
            }
         }
         return _loc1_;
      }
      
      private function _CitysquareRewardPreviewMinilayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 204;
            if(_loc3_ || _loc3_)
            {
               _loc1_.libNameLeft = "gui_popups_miniLayer";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.id = "okButton";
                  if(_loc3_ || _loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           _loc1_.document = this;
                           if(_loc2_ && _loc3_)
                           {
                           }
                           addr94:
                           BindingManager.executeBindings(this,"okButton",this.okButton);
                        }
                        §§goto(addr100);
                     }
                  }
               }
            }
         }
         this.okButton = _loc1_;
         if(_loc3_)
         {
            §§goto(addr94);
         }
         addr100:
         return _loc1_;
      }
      
      private function _CitysquareRewardPreviewMinilayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quest_bubble_icon_trophy";
            if(!_loc2_)
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(_loc3_)
               {
                  _loc1_.left = 9;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.top = -66;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr72);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr72);
            }
         }
         _loc1_.document = this;
         addr72:
         return _loc1_;
      }
      
      public function ___CitysquareRewardPreviewMinilayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.handleCreationComplete(param1);
         }
      }
      
      private function _CitysquareRewardPreviewMinilayer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || _loc3_)
            {
               §§push(§§newactivation());
               if(_loc2_)
               {
               }
               addr66:
               return §§pop().§§slot[1];
               addr65:
            }
            addr64:
            §§goto(addr65);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc2_ && _loc1_))
         {
            §§pop()[0] = new Binding(this,function():uint
            {
               return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
            },null,"uiInfolayerAlignmentLine.alignment");
            §§goto(addr64);
         }
         §§goto(addr66);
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
               if(_loc3_ || Boolean(param1))
               {
                  this._800887486flavourText = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get okButton() : MultistateButton
      {
         return this._1641788370okButton;
      }
      
      public function set okButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1641788370okButton;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1641788370okButton = param1;
                  if(_loc4_ || Boolean(_loc2_))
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
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"okButton",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardItemList() : List
      {
         return this._1440288096rewardItemList;
      }
      
      public function set rewardItemList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1440288096rewardItemList;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            §§goto(addr77);
         }
         this._1440288096rewardItemList = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardItemList",_loc2_,param1));
               }
            }
         }
         addr77:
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
   }
}

