package net.bigpoint.cityrama.view.miniLayer.ui
{
   import flashx.textLayout.conversion.TextConverter;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.miniLayer.vo.ConstructionMiniLayerVo;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PostitHeaderComponentMultiline;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class MysteryConstructionMiniLayer extends MiniLayerWindow
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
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
      
      private var _505916676finishConstruction:MultistateButton;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _273241018mainGroup:VGroup;
      
      private var _391232536postIts:HGroup;
      
      private var _110364485timer:TimerBarComponent;
      
      private var _500208440timerComponent:StickyNoteComponent;
      
      private var _707097038timerHeader:PostitHeaderComponentMultiline;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _constructionData:ConstructionMiniLayerVo;
      
      private var _isDirty:Boolean;
      
      public function MysteryConstructionMiniLayer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         mx_internal::_document = this;
         if(_loc2_ || Boolean(this))
         {
            this.width = 540;
            if(!_loc1_)
            {
               this.height = 313;
               if(_loc2_)
               {
                  this.showAttentionSign = true;
                  if(!_loc1_)
                  {
                     §§goto(addr68);
                  }
               }
            }
         }
         addr68:
         this.mxmlContentFactory = new DeferredInstanceFromFunction(this._MysteryConstructionMiniLayer_Array1_c);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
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
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponentVo = null;
         if(_loc2_)
         {
            super.commitProperties();
            if(_loc2_ || _loc2_)
            {
            }
            addr67:
            this.timerHeader.text = LocaUtils.getString("rcl.miniLayer.mysteryConstruction","rcl.miniLayer.mysteryConstruction.time");
            §§goto(addr74);
         }
         if(this._constructionData)
         {
            if(!_loc3_)
            {
               this.setTapes();
               if(!_loc3_)
               {
                  this.title = LocaUtils.getString("rcl.miniLayer.mysteryConstruction","rcl.miniLayer.mysteryConstruction.title");
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.flavourText.textFlow = TextConverter.importToFlow(LocaUtils.getString("rcl.miniLayer.mysteryConstruction","rcl.miniLayer.mysteryConstruction.flavour"),TextConverter.TEXT_FIELD_HTML_FORMAT);
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  addr74:
                  _loc1_ = new TimerBarComponentVo();
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(_loc1_);
                     §§push(this._constructionData.constructionStepEndTime);
                     if(!_loc3_)
                     {
                        §§push(§§pop() - this._constructionData.constructionStepLength);
                     }
                     §§pop().startTime = §§pop();
                     if(!_loc3_)
                     {
                        _loc1_.currentTime = this._constructionData.constructionCurrentTime;
                        if(_loc2_ || _loc2_)
                        {
                           _loc1_.targetTime = this._constructionData.constructionStepEndTime;
                           if(_loc2_ || _loc3_)
                           {
                           }
                        }
                        _loc1_.cycleLength = this._constructionData.constructionStepLength;
                        if(!(_loc3_ && _loc2_))
                        {
                           §§push(_loc1_);
                           §§push(this._constructionData.hasStarted);
                           if(_loc2_ || _loc3_)
                           {
                              §§push(!§§pop());
                           }
                           §§pop().waitingForStart = §§pop();
                           if(!_loc3_)
                           {
                              _loc1_.userMayStart = true;
                              if(!_loc3_)
                              {
                                 this.timer.data = _loc1_;
                                 if(!_loc3_)
                                 {
                                    this.timerComponent.tapeLeft = true;
                                    if(_loc2_ || Boolean(_loc1_))
                                    {
                                    }
                                 }
                              }
                              addr204:
                              this._isDirty = false;
                           }
                        }
                        §§goto(addr207);
                     }
                     §§goto(addr195);
                  }
                  this.finishConstruction.label = LocaUtils.getThousendSeperatedNumber(this._constructionData.realCurrencyCosts);
                  if(!_loc3_)
                  {
                     addr195:
                     this.setTooltips();
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr204);
                     }
                  }
                  §§goto(addr207);
               }
            }
            §§goto(addr67);
         }
         addr207:
      }
      
      private function setTooltips() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.timer.progressBar.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.miniLayer"),String("rcl.tooltips.miniLayer.mysteryConstruction.timer"));
         }
      }
      
      public function setData(param1:ConstructionMiniLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(!RandomUtilities.isEqual(param1,this._constructionData))
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  this._isDirty = true;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               addr68:
               this.invalidateProperties();
            }
            §§goto(addr70);
         }
         this._constructionData = param1;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr68);
         }
         addr70:
      }
      
      private function setTapes() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this.timerComponent);
            if(!_loc2_)
            {
               §§pop().rightTape.setStyle("top",20);
               if(_loc1_ || _loc1_)
               {
                  §§push(this.timerComponent);
                  if(!_loc2_)
                  {
                     §§pop().rightTape.setStyle("bottom",20);
                     if(_loc1_)
                     {
                     }
                  }
               }
               §§goto(addr75);
            }
            §§goto(addr63);
         }
         §§push(this.timerComponent);
         if(_loc1_)
         {
            addr63:
            §§pop().leftTape.setStyle("top",10);
            if(!_loc2_)
            {
               addr71:
               this.timerComponent.leftTape.setStyle("bottom",10);
            }
            addr75:
            return;
         }
         §§goto(addr71);
      }
      
      private function _MysteryConstructionMiniLayer_Array1_c() : Array
      {
         return [this._MysteryConstructionMiniLayer_VGroup1_i()];
      }
      
      private function _MysteryConstructionMiniLayer_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.paddingTop = 10;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.paddingBottom = 45;
                  if(_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr132);
               }
               addr76:
               _loc1_.mxmlContent = [this._MysteryConstructionMiniLayer_LocaLabel1_i(),this._MysteryConstructionMiniLayer_HGroup1_i(),this._MysteryConstructionMiniLayer_Group1_c(),this._MysteryConstructionMiniLayer_HGroup2_c()];
               if(_loc2_)
               {
                  _loc1_.id = "mainGroup";
                  if(_loc2_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     addr121:
                     this.mainGroup = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr132);
               }
               _loc1_.document = this;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr121);
               }
            }
            _loc1_.gap = -20;
            if(_loc2_ || _loc3_)
            {
               §§goto(addr76);
            }
         }
         BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
         addr132:
         return _loc1_;
      }
      
      private function _MysteryConstructionMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.height = 45;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentWidth = 85;
               if(_loc3_)
               {
               }
               addr57:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     addr84:
                     BindingManager.executeBindings(this,"flavourText",this.flavourText);
                  }
                  §§goto(addr90);
               }
            }
            _loc1_.styleName = "miniLayerFlavourText";
            if(_loc3_)
            {
               _loc1_.id = "flavourText";
               if(_loc3_)
               {
                  §§goto(addr57);
               }
               §§goto(addr90);
            }
         }
         this.flavourText = _loc1_;
         if(_loc3_)
         {
            §§goto(addr84);
         }
         addr90:
         return _loc1_;
      }
      
      private function _MysteryConstructionMiniLayer_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.height = 170;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._MysteryConstructionMiniLayer_StickyNoteComponent1_i()];
                  if(_loc3_)
                  {
                     _loc1_.id = "postIts";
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
                     }
                     this.postIts = _loc1_;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr97);
                  }
               }
            }
         }
         BindingManager.executeBindings(this,"postIts",this.postIts);
         addr97:
         return _loc1_;
      }
      
      private function _MysteryConstructionMiniLayer_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.width = 240;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.height = 125;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr112);
            }
            §§goto(addr85);
         }
         _loc1_.tapeRight = true;
         if(_loc3_ || _loc3_)
         {
            _loc1_.tapeLeft = true;
            if(_loc3_)
            {
               _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._MysteryConstructionMiniLayer_Array4_c);
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr85);
            }
            §§goto(addr102);
         }
         _loc1_.id = "timerComponent";
         if(_loc3_)
         {
            addr85:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr102:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr112);
            }
            this.timerComponent = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr112);
         }
         addr112:
         BindingManager.executeBindings(this,"timerComponent",this.timerComponent);
         return _loc1_;
      }
      
      private function _MysteryConstructionMiniLayer_Array4_c() : Array
      {
         return [this._MysteryConstructionMiniLayer_VGroup2_c()];
      }
      
      private function _MysteryConstructionMiniLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.height = 110;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     addr98:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                     §§goto(addr111);
                  }
               }
               §§goto(addr108);
            }
            _loc1_.gap = 10;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            addr108:
            _loc1_.document = this;
            addr111:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._MysteryConstructionMiniLayer_PostitHeaderComponentMultiline1_i(),this._MysteryConstructionMiniLayer_TimerBarComponent1_i()];
         if(_loc3_ || _loc2_)
         {
         }
         §§goto(addr98);
      }
      
      private function _MysteryConstructionMiniLayer_PostitHeaderComponentMultiline1_i() : PostitHeaderComponentMultiline
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponentMultiline = new PostitHeaderComponentMultiline();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.id = "timerHeader";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  addr63:
                  BindingManager.executeBindings(this,"timerHeader",this.timerHeader);
               }
               addr53:
               this.timerHeader = _loc1_;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr63);
               }
            }
            §§goto(addr69);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr53);
         }
         addr69:
         return _loc1_;
      }
      
      private function _MysteryConstructionMiniLayer_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(!_loc3_)
         {
            _loc1_.showBoostButton = false;
            if(_loc2_)
            {
               _loc1_.id = "timer";
               if(_loc2_ || Boolean(this))
               {
               }
               addr63:
               BindingManager.executeBindings(this,"timer",this.timer);
               §§goto(addr69);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               addr69:
               return _loc1_;
            }
         }
         this.timer = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr63);
      }
      
      private function _MysteryConstructionMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 25;
            if(!(_loc3_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr44);
            }
         }
         _loc1_.document = this;
         addr44:
         return _loc1_;
      }
      
      private function _MysteryConstructionMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.gap = 6;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._MysteryConstructionMiniLayer_MultistateButton1_i()];
               if(_loc2_)
               {
               }
               addr61:
               _loc1_.document = this;
            }
            §§goto(addr64);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               §§goto(addr61);
            }
         }
         addr64:
         return _loc1_;
      }
      
      private function _MysteryConstructionMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 204;
            if(!_loc2_)
            {
               _loc1_.imageNameLeft = "dd_button_icon";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.libNameLeft = "gui_resources_icons";
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr67);
               }
               _loc1_.id = "finishConstruction";
               if(!(_loc2_ && _loc3_))
               {
                  addr67:
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.document = this;
                        if(_loc2_ && Boolean(this))
                        {
                        }
                        §§goto(addr105);
                     }
                  }
                  this.finishConstruction = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr105);
               }
            }
         }
         BindingManager.executeBindings(this,"finishConstruction",this.finishConstruction);
         addr105:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get finishConstruction() : MultistateButton
      {
         return this._505916676finishConstruction;
      }
      
      public function set finishConstruction(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._505916676finishConstruction;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"finishConstruction",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._505916676finishConstruction = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._800887486flavourText = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : VGroup
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._273241018mainGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._273241018mainGroup = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get postIts() : HGroup
      {
         return this._391232536postIts;
      }
      
      public function set postIts(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._391232536postIts;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._391232536postIts = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"postIts",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get timer() : TimerBarComponent
      {
         return this._110364485timer;
      }
      
      public function set timer(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._110364485timer;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._110364485timer = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timer",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get timerComponent() : StickyNoteComponent
      {
         return this._500208440timerComponent;
      }
      
      public function set timerComponent(param1:StickyNoteComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._500208440timerComponent;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._500208440timerComponent = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timerComponent",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get timerHeader() : PostitHeaderComponentMultiline
      {
         return this._707097038timerHeader;
      }
      
      public function set timerHeader(param1:PostitHeaderComponentMultiline) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._707097038timerHeader;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            §§goto(addr67);
         }
         this._707097038timerHeader = param1;
         if(_loc3_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timerHeader",_loc2_,param1));
               }
            }
         }
         addr67:
      }
   }
}

