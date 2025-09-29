package net.bigpoint.cityrama.view.miniLayer.ui
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.cinema.vo.CinemaRewardMiniLayerVo;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.RewardItemComponent;
   import net.bigpoint.cityrama.view.common.components.StepMarkerBarComponent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class CinemaRewardMiniLayer extends MiniLayerWindow
   {
      public static const EVENT_WATCH_MORE:String = "EVENT_WATCH_MORE";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         EVENT_WATCH_MORE = "EVENT_WATCH_MORE";
         if(_loc2_)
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
      
      private var _800887486flavourText:LocaLabel;
      
      private var _1166031975headerLabel:LocaLabel;
      
      private var _8439162mainText:LocaLabel;
      
      private var _1641788370okButton:MultistateButton;
      
      private var _1101149125rewardItemComponent:RewardItemComponent;
      
      private var _1893598809stepBar:StepMarkerBarComponent;
      
      private var _1076356374watchMoreButton:MultistateButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CinemaRewardMiniLayerVo;
      
      private var _isDirty:Boolean;
      
      public function CinemaRewardMiniLayer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_)
            {
            }
            this.width = 540;
            §§goto(addr33);
         }
         mx_internal::_document = this;
         if(_loc1_ || _loc1_)
         {
            addr33:
            if(_loc1_ || Boolean(this))
            {
               addr50:
               this.height = 313;
               if(_loc1_)
               {
                  this.showSparkle = false;
                  if(!(_loc2_ && _loc1_))
                  {
                     this.mxmlContentFactory = new DeferredInstanceFromFunction(this._CinemaRewardMiniLayer_Array1_c);
                     if(_loc1_ || _loc2_)
                     {
                     }
                  }
               }
               this.addEventListener("creationComplete",this.___CinemaRewardMiniLayer_MiniLayerWindow1_creationComplete);
            }
            return;
         }
         §§goto(addr50);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(this))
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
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
            title = LocaUtils.getString("rcl.miniLayer.cinemaReward","rcl.miniLayer.cinemaReward.title.capital");
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(Boolean(this._data));
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        §§pop();
                        if(_loc3_ || _loc2_)
                        {
                           §§push(this._isDirty);
                           if(_loc3_ || _loc3_)
                           {
                              §§push(§§pop());
                           }
                        }
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc3_)
                  {
                  }
                  addr189:
                  this.rewardItemComponent.data = this._data.rewardData;
                  if(!_loc2_)
                  {
                     this.stepBar.data = this._data.stepBarData;
                  }
               }
               §§goto(addr203);
            }
            this._isDirty = false;
            if(!(_loc2_ && _loc2_))
            {
               this.flavourText.text = this._data.flavourText;
               if(_loc2_ && _loc2_)
               {
               }
               addr102:
               this.okButton.toolTip = closeButton.toolTip;
               §§goto(addr100);
            }
            §§push(this.okButton);
            if(_loc3_)
            {
               §§pop().label = this._data.okButtonLabel;
               if(!(_loc2_ && _loc2_))
               {
                  addr100:
                  if(!(_loc2_ && _loc3_))
                  {
                     §§push(this.watchMoreButton);
                     if(_loc3_)
                     {
                        §§push(this._data);
                        if(!_loc2_)
                        {
                           addr138:
                           §§push(§§pop().watchMoreButtonLabel);
                           if(!_loc2_)
                           {
                              §§pop().label = §§pop();
                              addr146:
                              if(_loc3_)
                              {
                                 §§push(this.watchMoreButton);
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§push(this._data);
                                 }
                              }
                              §§push(this.watchMoreButton);
                           }
                           §§pop().toolTip = §§pop();
                           if(_loc3_ || _loc3_)
                           {
                              §§goto(addr146);
                           }
                        }
                        §§goto(addr138);
                        §§push(§§pop().watchMoreButtonTooltip);
                     }
                     §§pop().includeInLayout = this.watchMoreButton.visible = this._data.watchMoreButtonIncludeInLayout;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr203);
                  }
                  this.headerLabel.text = this._data.headerText;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr203);
               }
            }
            §§goto(addr102);
         }
         this.mainText.text = this._data.layerText;
         if(_loc3_)
         {
            §§goto(addr189);
         }
         addr203:
      }
      
      public function set data(param1:CinemaRewardMiniLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_)
               {
               }
               addr41:
               this._isDirty = true;
               if(_loc3_ || Boolean(this))
               {
                  invalidateProperties();
               }
            }
            §§goto(addr53);
         }
         this._data = param1;
         if(!_loc2_)
         {
            §§goto(addr41);
         }
         addr53:
      }
      
      private function handleOKClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            dispatchEvent(new Event(Event.CLOSE,true,true));
            if(_loc3_ || _loc2_)
            {
               this.okButton.enabled = false;
            }
         }
      }
      
      private function handleWatchMore(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            dispatchEvent(new Event(EVENT_WATCH_MORE,true,true));
            if(!(_loc3_ && _loc3_))
            {
               this.watchMoreButton.enabled = false;
            }
         }
      }
      
      private function _CinemaRewardMiniLayer_Array1_c() : Array
      {
         return [this._CinemaRewardMiniLayer_VGroup1_c(),this._CinemaRewardMiniLayer_BriskImageDynaLib2_c()];
      }
      
      private function _CinemaRewardMiniLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.percentHeight = 100;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.paddingBottom = 25;
                     if(!_loc3_)
                     {
                        _loc1_.gap = -10;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               §§goto(addr109);
            }
            §§goto(addr96);
         }
         _loc1_.mxmlContent = [this._CinemaRewardMiniLayer_HGroup1_c(),this._CinemaRewardMiniLayer_Group1_c(),this._CinemaRewardMiniLayer_HGroup2_c(),this._CinemaRewardMiniLayer_HGroup5_c()];
         if(!(_loc3_ && _loc2_))
         {
            addr96:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  addr106:
                  _loc1_.document = this;
               }
            }
            addr109:
            return _loc1_;
         }
         §§goto(addr106);
      }
      
      private function _CinemaRewardMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.height = 40;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               addr47:
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._CinemaRewardMiniLayer_LocaLabel1_i()];
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr81);
            }
            §§goto(addr71);
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr47);
         }
         addr71:
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr81);
            }
         }
         addr81:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CinemaRewardMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 80;
            if(_loc3_ || _loc3_)
            {
               _loc1_.styleName = "miniLayerFlavourText";
               if(_loc2_ && _loc3_)
               {
               }
            }
            _loc1_.maxDisplayedLines = 2;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.id = "flavourText";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr105);
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr105);
               }
            }
            this.flavourText = _loc1_;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr105);
         }
         BindingManager.executeBindings(this,"flavourText",this.flavourText);
         addr105:
         return _loc1_;
      }
      
      private function _CinemaRewardMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.height = 20;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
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
      
      private function _CinemaRewardMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 90;
            if(_loc3_ || _loc2_)
            {
            }
            addr93:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr98:
                  _loc1_.document = this;
               }
            }
            §§goto(addr101);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || _loc2_)
            {
               _loc1_.horizontalAlign = "right";
               if(_loc3_)
               {
                  _loc1_.gap = 20;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               addr101:
               return _loc1_;
            }
            _loc1_.mxmlContent = [this._CinemaRewardMiniLayer_RewardItemComponent1_i(),this._CinemaRewardMiniLayer_Group2_c()];
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr93);
         }
         §§goto(addr98);
      }
      
      private function _CinemaRewardMiniLayer_RewardItemComponent1_i() : RewardItemComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RewardItemComponent = new RewardItemComponent();
         if(_loc2_)
         {
            _loc1_.id = "rewardItemComponent";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.rewardItemComponent = _loc1_;
         if(_loc2_)
         {
            §§goto(addr63);
         }
         addr63:
         BindingManager.executeBindings(this,"rewardItemComponent",this.rewardItemComponent);
         return _loc1_;
      }
      
      private function _CinemaRewardMiniLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 140;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr58);
         }
         _loc1_.width = 257;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               §§goto(addr58);
            }
            §§goto(addr72);
         }
         addr58:
         _loc1_.mxmlContent = [this._CinemaRewardMiniLayer_BriskImageDynaLib1_c(),this._CinemaRewardMiniLayer_VGroup2_c()];
         if(_loc2_ || _loc3_)
         {
            addr72:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr80);
         }
         _loc1_.document = this;
         addr80:
         return _loc1_;
      }
      
      private function _CinemaRewardMiniLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_FriendBook";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.dynaBmpSourceName = "quadrillepaper_small";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(_loc1_)))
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
      
      private function _CinemaRewardMiniLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "top";
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.top = 10;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.percentHeight = 100;
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.percentWidth = 100;
                        if(_loc3_)
                        {
                        }
                     }
                     addr94:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                     §§goto(addr107);
                  }
               }
               _loc1_.document = this;
               §§goto(addr107);
            }
            _loc1_.horizontalCenter = 0;
            if(_loc2_ && _loc2_)
            {
            }
            addr107:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._CinemaRewardMiniLayer_Group3_c(),this._CinemaRewardMiniLayer_Group4_c(),this._CinemaRewardMiniLayer_LocaLabel3_i(),this._CinemaRewardMiniLayer_Group5_c(),this._CinemaRewardMiniLayer_HGroup4_c()];
         if(_loc3_)
         {
         }
         §§goto(addr94);
      }
      
      private function _CinemaRewardMiniLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 90;
            if(_loc2_)
            {
               _loc1_.height = 34;
               if(_loc3_ && _loc2_)
               {
               }
               addr67:
               _loc1_.document = this;
            }
            _loc1_.mxmlContent = [this._CinemaRewardMiniLayer_BlueBarComponent1_c(),this._CinemaRewardMiniLayer_HGroup3_c()];
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr67);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _CinemaRewardMiniLayer_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr41);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_)
         {
            addr41:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr46:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr46);
      }
      
      private function _CinemaRewardMiniLayer_HGroup3_c() : HGroup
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
               if(_loc3_)
               {
                  _loc1_.percentWidth = 90;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr84);
               }
            }
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._CinemaRewardMiniLayer_LocaLabel2_i()];
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr84);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         addr84:
         return _loc1_;
      }
      
      private function _CinemaRewardMiniLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.styleName = "fieldInfoHeader";
            if(_loc2_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.id = "headerLabel";
                     if(_loc3_ && _loc2_)
                     {
                     }
                     addr88:
                     BindingManager.executeBindings(this,"headerLabel",this.headerLabel);
                  }
                  addr78:
                  this.headerLabel = _loc1_;
                  if(_loc2_ || _loc2_)
                  {
                     §§goto(addr88);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr88);
               }
            }
            §§goto(addr78);
         }
         return _loc1_;
      }
      
      private function _CinemaRewardMiniLayer_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 2;
            if(_loc2_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr49);
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _CinemaRewardMiniLayer_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.percentWidth = 90;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(_loc3_)
                  {
                     _loc1_.id = "mainText";
                     if(!_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || Boolean(_loc1_))
                           {
                              _loc1_.document = this;
                              if(_loc2_)
                              {
                              }
                           }
                        }
                     }
                  }
               }
               §§goto(addr95);
            }
            this.mainText = _loc1_;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr95);
         }
         BindingManager.executeBindings(this,"mainText",this.mainText);
         addr95:
         return _loc1_;
      }
      
      private function _CinemaRewardMiniLayer_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 1;
            if(_loc2_ || _loc2_)
            {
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
      
      private function _CinemaRewardMiniLayer_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 90;
            if(_loc3_ || _loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            addr71:
            _loc1_.document = this;
            §§goto(addr74);
         }
         _loc1_.horizontalAlign = "left";
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._CinemaRewardMiniLayer_StepMarkerBarComponent1_i()];
            if(_loc3_)
            {
            }
            addr74:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr71);
            }
         }
         §§goto(addr71);
      }
      
      private function _CinemaRewardMiniLayer_StepMarkerBarComponent1_i() : StepMarkerBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StepMarkerBarComponent = new StepMarkerBarComponent();
         if(_loc3_)
         {
            _loc1_.addMouseListener = false;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 90;
               if(!_loc2_)
               {
                  _loc1_.scaleX = 0.5;
                  if(!_loc2_)
                  {
                     _loc1_.scaleY = 0.5;
                     if(_loc3_)
                     {
                        _loc1_.id = "stepBar";
                        if(!_loc2_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_ && Boolean(this))
                              {
                              }
                           }
                        }
                     }
                  }
               }
               addr79:
               this.stepBar = _loc1_;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr89:
                  BindingManager.executeBindings(this,"stepBar",this.stepBar);
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr79);
         }
         §§goto(addr89);
      }
      
      private function _CinemaRewardMiniLayer_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.gap = 2;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr58);
         }
         _loc1_.mxmlContent = [this._CinemaRewardMiniLayer_MultistateButton1_i(),this._CinemaRewardMiniLayer_MultistateButton2_i()];
         if(_loc3_ || _loc2_)
         {
            addr58:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  addr68:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _CinemaRewardMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc2_)
         {
            _loc1_.styleName = "confirm";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.width = 204;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr54);
            }
            _loc1_.addEventListener("click",this.__okButton_click);
            if(_loc3_)
            {
               addr54:
               _loc1_.id = "okButton";
               if(_loc2_)
               {
               }
               §§goto(addr71);
            }
            addr71:
            _loc1_.document = this;
            if(_loc3_)
            {
               addr76:
               this.okButton = _loc1_;
               if(!_loc2_)
               {
                  BindingManager.executeBindings(this,"okButton",this.okButton);
               }
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         §§goto(addr76);
      }
      
      public function __okButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.handleOKClick(param1);
         }
      }
      
      private function _CinemaRewardMiniLayer_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc2_)
         {
            _loc1_.width = 204;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.addEventListener("click",this.__watchMoreButton_click);
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.id = "watchMoreButton";
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr97);
               }
            }
            addr81:
            this.watchMoreButton = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               addr91:
               BindingManager.executeBindings(this,"watchMoreButton",this.watchMoreButton);
            }
            §§goto(addr97);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr91);
            }
            addr97:
            return _loc1_;
         }
         §§goto(addr81);
      }
      
      public function __watchMoreButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.handleWatchMore(param1);
         }
      }
      
      private function _CinemaRewardMiniLayer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaBmpSourceName = "quest_bubble_icon_trophy";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.left = 9;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.top = -66;
                     if(_loc2_)
                     {
                     }
                     addr78:
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr81);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr78);
            }
         }
         addr81:
         return _loc1_;
      }
      
      public function ___CinemaRewardMiniLayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._800887486flavourText;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._800887486flavourText = param1;
                  if(_loc3_ && Boolean(this))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get headerLabel() : LocaLabel
      {
         return this._1166031975headerLabel;
      }
      
      public function set headerLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1166031975headerLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr43:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerLabel",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._1166031975headerLabel = param1;
         if(!_loc4_)
         {
            §§goto(addr43);
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainText() : LocaLabel
      {
         return this._8439162mainText;
      }
      
      public function set mainText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._8439162mainText;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr69:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainText",_loc2_,param1));
            }
            §§goto(addr77);
         }
         this._8439162mainText = param1;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  §§goto(addr69);
               }
            }
         }
         addr77:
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
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1641788370okButton = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"okButton",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || _loc3_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardItemComponent() : RewardItemComponent
      {
         return this._1101149125rewardItemComponent;
      }
      
      public function set rewardItemComponent(param1:RewardItemComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1101149125rewardItemComponent;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1101149125rewardItemComponent = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardItemComponent",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get stepBar() : StepMarkerBarComponent
      {
         return this._1893598809stepBar;
      }
      
      public function set stepBar(param1:StepMarkerBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1893598809stepBar;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1893598809stepBar = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stepBar",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get watchMoreButton() : MultistateButton
      {
         return this._1076356374watchMoreButton;
      }
      
      public function set watchMoreButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1076356374watchMoreButton;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1076356374watchMoreButton = param1;
                  if(!_loc3_)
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"watchMoreButton",_loc2_,param1));
         addr63:
      }
   }
}

