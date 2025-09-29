package net.bigpoint.cityrama.view.miniLayer.ui
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.model.miniLayer.vo.EmergencyCleanupMiniLayerVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicPlusButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.skins.DynamicPlusButtonSkin;
   import net.bigpoint.cityrama.view.productionBook.ui.components.ProductionNeedItemRendered;
   import net.bigpoint.cityrama.view.productionBook.ui.skins.NeedsListSkin;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class EmergencyCleanupMiniLayer extends MiniLayerWindow
   {
      public static const OK:String = "OK";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         OK = "OK";
         if(_loc2_ || _loc2_)
         {
         }
         §§goto(addr67);
      }
      
      public static const RC:String = "RC";
      
      if(!(_loc1_ && _loc2_))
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
      addr67:
      
      private var _496408456buildCosts:List;
      
      private var _1602367816emergencyCleanupImage:BriskImageDynaLib;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _1221270899header:LocaLabel;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _70621023neededGoods:LocaLabel;
      
      private var _781580483rcButton:DynamicPlusButton;
      
      private var _1943111220startButton:MultistateButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:EmergencyCleanupMiniLayerVo;
      
      private var _dirty:Boolean;
      
      public function EmergencyCleanupMiniLayer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
            if(_loc2_ || _loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc1_)
               {
               }
               §§goto(addr88);
            }
            §§goto(addr61);
         }
         this.width = 540;
         if(!(_loc1_ && _loc1_))
         {
            addr61:
            this.height = 313;
            if(!(_loc1_ && Boolean(this)))
            {
               addr71:
               this.showAttentionSign = true;
               if(_loc2_ || _loc1_)
               {
                  §§goto(addr88);
               }
            }
            addr88:
            this.mxmlContentFactory = new DeferredInstanceFromFunction(this._EmergencyCleanupMiniLayer_Array1_c);
            if(!(_loc1_ && Boolean(this)))
            {
               this.addEventListener("creationComplete",this.___EmergencyCleanupMiniLayer_MiniLayerWindow1_creationComplete);
            }
            return;
         }
         §§goto(addr71);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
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
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      public function setData(param1:EmergencyCleanupMiniLayerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(!_loc3_)
               {
                  this._dirty = true;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr50:
                  this.invalidateProperties();
               }
            }
            §§goto(addr52);
         }
         this._data = param1;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr50);
         }
         addr52:
      }
      
      private function handleOkClick(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            dispatchEvent(new Event(OK));
         }
      }
      
      private function handleRcClick(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            dispatchEvent(new Event(RC));
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.commitProperties();
            if(_loc1_)
            {
               §§push(this._dirty);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(§§pop());
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(§§pop())
                     {
                        if(_loc1_ || _loc2_)
                        {
                           §§pop();
                           if(_loc1_)
                           {
                              §§push(this._data);
                              if(_loc1_ || _loc1_)
                              {
                                 §§push(§§pop() == null);
                                 if(_loc1_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc2_ && _loc2_)
                                    {
                                    }
                                 }
                              }
                              addr244:
                              if(§§pop().productionNeedVo.requiredAmount > this._data.productionNeedVo.stockAmount)
                              {
                                 if(!_loc2_)
                                 {
                                    addr255:
                                    this.startButton.enabled = false;
                                    addr253:
                                    if(_loc1_)
                                    {
                                    }
                                    §§goto(addr336);
                                 }
                              }
                              §§push(this.emergencyCleanupImage);
                              if(_loc1_)
                              {
                                 §§push(this._data);
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§goto(addr324);
                                 }
                                 addr323:
                                 addr324:
                                 §§push(§§pop().swfName);
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§pop().dynaSWFFileName = §§pop();
                                    if(_loc1_ || _loc2_)
                                    {
                                       addr288:
                                       §§push(this.emergencyCleanupImage);
                                       if(_loc1_ || _loc2_)
                                       {
                                       }
                                       addr321:
                                       §§push(this._data);
                                    }
                                 }
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(_loc2_)
                                 {
                                 }
                                 addr336:
                                 return;
                                 §§push(§§pop().bmpName);
                              }
                              §§push(this._data);
                              if(_loc1_ || _loc2_)
                              {
                                 §§push(§§pop().libName);
                                 if(_loc1_)
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    if(!_loc2_)
                                    {
                                       addr319:
                                       §§goto(addr321);
                                       §§push(this.emergencyCleanupImage);
                                    }
                                 }
                                 §§goto(addr324);
                              }
                              §§goto(addr323);
                           }
                           addr327:
                           this.buildCosts.dataProvider = new ArrayCollection([this._data.productionNeedVo]);
                           §§goto(addr336);
                        }
                     }
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           this._dirty = false;
                           if(_loc1_ || Boolean(this))
                           {
                           }
                           this.infoLabel.text = StringUtil.substitute(this._data.instantFinishText,this._data.instantRCCosts);
                           addr156:
                           if(!_loc2_)
                           {
                              addr231:
                              §§push(this.rcButton);
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§push(this._data);
                                 if(_loc1_)
                                 {
                                    §§pop().priceToConfirm = §§pop().instantRCCosts;
                                    if(!_loc2_)
                                    {
                                       addr193:
                                       §§push(this._data);
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          §§push(§§pop().hasEnoughRC);
                                       }
                                       §§goto(addr244);
                                    }
                                    §§goto(addr319);
                                 }
                                 addr233:
                                 §§pop().toolTip = §§pop().instantFinishToolTipBad;
                                 if(_loc1_ || Boolean(this))
                                 {
                                    addr242:
                                    §§goto(addr244);
                                    §§push(this._data);
                                 }
                              }
                              §§goto(addr233);
                              §§push(this._data);
                           }
                           §§goto(addr288);
                        }
                        this.title = this._data.title;
                        if(_loc1_ || Boolean(this))
                        {
                           this.header.text = this._data.header;
                           if(!_loc2_)
                           {
                              this.flavourText.text = this._data.flavourText;
                              if(_loc1_ || _loc2_)
                              {
                                 this.neededGoods.text = this._data.productionNeedVo.requiredAmount + " X";
                                 if(_loc2_ && _loc1_)
                                 {
                                 }
                                 §§goto(addr288);
                              }
                              §§goto(addr193);
                           }
                           addr229:
                           §§goto(addr231);
                           §§push(this.rcButton);
                        }
                     }
                     §§goto(addr336);
                  }
               }
               if(!§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(this.rcButton);
                     if(_loc1_ || Boolean(this))
                     {
                        §§pop().showPlus = true;
                        if(_loc1_ || _loc1_)
                        {
                           §§goto(addr229);
                        }
                        §§goto(addr327);
                     }
                     §§goto(addr231);
                  }
                  §§goto(addr253);
               }
               §§goto(addr242);
            }
         }
         §§push(this.startButton);
         if(!(_loc2_ && _loc2_))
         {
            §§pop().label = this._data.buttonText;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr156);
            }
            §§goto(addr193);
         }
         §§goto(addr255);
      }
      
      protected function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.startButton.addEventListener(MouseEvent.CLICK,this.handleOkClick);
            if(_loc3_)
            {
            }
            §§goto(addr43);
         }
         this.rcButton.addEventListener(MouseEvent.CLICK,this.handleRcClick);
         addr43:
      }
      
      private function _EmergencyCleanupMiniLayer_Array1_c() : Array
      {
         return [this._EmergencyCleanupMiniLayer_Group1_c(),this._EmergencyCleanupMiniLayer_Group5_c()];
      }
      
      private function _EmergencyCleanupMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._EmergencyCleanupMiniLayer_HGroup1_c()];
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr76:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr76);
               }
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.left = 12;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
               §§goto(addr63);
            }
            _loc1_.mxmlContent = [this._EmergencyCleanupMiniLayer_Group2_c(),this._EmergencyCleanupMiniLayer_VGroup1_c()];
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr63);
            }
         }
         _loc1_.document = this;
         addr63:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._EmergencyCleanupMiniLayer_BriskImageDynaLib1_c(),this._EmergencyCleanupMiniLayer_BriskImageDynaLib2_i()];
            if(_loc2_)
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
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaBmpSourceName = "quest_polaroidframe";
            if(_loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr64:
               _loc1_.document = this;
            }
            §§goto(addr67);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr64);
            }
         }
         addr67:
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.top = 9;
            if(_loc2_)
            {
               _loc1_.left = 10;
               if(!_loc3_)
               {
                  _loc1_.id = "emergencyCleanupImage";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     this.emergencyCleanupImage = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr79);
            }
         }
         BindingManager.executeBindings(this,"emergencyCleanupImage",this.emergencyCleanupImage);
         addr79:
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.paddingTop = 50;
                  if(!_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_ || _loc2_)
                     {
                     }
                     addr73:
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr81);
               }
               _loc1_.mxmlContent = [this._EmergencyCleanupMiniLayer_Group3_c(),this._EmergencyCleanupMiniLayer_HGroup3_c()];
               if(!_loc2_)
               {
                  §§goto(addr73);
               }
            }
         }
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 124;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._EmergencyCleanupMiniLayer_BriskImageDynaLib3_c(),this._EmergencyCleanupMiniLayer_BriskMCDynaLib1_c(),this._EmergencyCleanupMiniLayer_VGroup2_c()];
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
            }
            §§goto(addr75);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr75);
            }
         }
         addr75:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaBmpSourceName = "paper_quadrille_small";
            if(!_loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_miniLayer";
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.percentWidth = 50;
                  if(_loc3_)
                  {
                  }
                  _loc1_.horizontalCenter = 0;
                  §§goto(addr57);
               }
            }
            _loc1_.top = -5;
            if(!_loc2_)
            {
               §§goto(addr57);
            }
         }
         _loc1_.document = this;
         addr57:
         if(!(_loc2_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(this))
               {
               }
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.gap = 5;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr90);
               }
            }
            _loc1_.mxmlContent = [this._EmergencyCleanupMiniLayer_LocaLabel1_i(),this._EmergencyCleanupMiniLayer_BriskImageDynaLib4_c(),this._EmergencyCleanupMiniLayer_HGroup2_c()];
            §§goto(addr57);
         }
         _loc1_.paddingTop = 20;
         if(!(_loc2_ && _loc2_))
         {
            addr57:
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr90);
                  }
               }
            }
            §§goto(addr90);
         }
         addr90:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.text = "Dev: Awesome Headline";
            if(_loc2_)
            {
               _loc1_.styleName = "residentialOutputHeader";
               if(_loc2_)
               {
                  _loc1_.id = "header";
                  if(_loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr63);
            }
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr63);
         }
         addr63:
         this.header = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"header",this.header);
         }
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "head_line_long";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr64);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr64);
            }
         }
         addr64:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr88);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.verticalCenter = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._EmergencyCleanupMiniLayer_LocaLabel2_i(),this._EmergencyCleanupMiniLayer_List1_i()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr88);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr88);
            }
         }
         addr88:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.text = "Dev: 3 x";
            if(_loc2_)
            {
               _loc1_.width = 60;
               if(_loc2_)
               {
               }
               §§goto(addr110);
            }
         }
         _loc1_.height = 70;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "levelLabel";
            if(_loc2_)
            {
               _loc1_.setStyle("textAlign","center");
               if(_loc2_)
               {
               }
               §§goto(addr110);
            }
            _loc1_.setStyle("verticalAlign","middle");
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.id = "neededGoods";
               if(_loc3_ && Boolean(this))
               {
               }
            }
            addr105:
            this.neededGoods = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr110);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               addr110:
               BindingManager.executeBindings(this,"neededGoods",this.neededGoods);
               return _loc1_;
            }
         }
         §§goto(addr105);
      }
      
      private function _EmergencyCleanupMiniLayer_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(_loc2_)
         {
            _loc1_.itemRenderer = this._EmergencyCleanupMiniLayer_ClassFactory1_c();
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr58);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.setStyle("skinClass",NeedsListSkin);
            if(!(_loc3_ && _loc2_))
            {
               addr58:
               _loc1_.id = "buildCosts";
               if(_loc2_)
               {
                  addr63:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        addr75:
                        _loc1_.document = this;
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                     §§goto(addr96);
                  }
                  this.buildCosts = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr96);
               }
               BindingManager.executeBindings(this,"buildCosts",this.buildCosts);
               addr96:
               return _loc1_;
            }
            §§goto(addr63);
         }
         §§goto(addr75);
      }
      
      private function _EmergencyCleanupMiniLayer_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_)
         {
            _loc1_.generator = ProductionNeedItemRendered;
         }
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.width = 250;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._EmergencyCleanupMiniLayer_Group4_c(),this._EmergencyCleanupMiniLayer_DynamicPlusButton1_i()];
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr66);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._EmergencyCleanupMiniLayer_LocaLabel3_i(),this._EmergencyCleanupMiniLayer_MultistateButton1_i()];
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr65);
            }
            §§goto(addr62);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr62:
               _loc1_.document = this;
               §§goto(addr65);
            }
         }
         addr65:
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.styleName = "residentialProgressComment";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.text = "Dev: Kauf mich";
                  if(_loc2_)
                  {
                  }
                  addr71:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc2_)
                     {
                     }
                     addr103:
                     BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
                     §§goto(addr109);
                  }
               }
               addr88:
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr109);
            }
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.id = "infoLabel";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§goto(addr71);
                  }
                  addr109:
                  return _loc1_;
               }
               §§goto(addr103);
            }
            §§goto(addr88);
         }
         this.infoLabel = _loc1_;
         if(_loc2_ || _loc2_)
         {
         }
         §§goto(addr103);
      }
      
      private function _EmergencyCleanupMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc2_)
                  {
                     _loc1_.label = "Dev: Starten";
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.imageNameLeft = "button_icon_build";
                        if(_loc3_)
                        {
                        }
                        §§goto(addr114);
                     }
                  }
                  addr66:
                  _loc1_.id = "startButton";
                  if(_loc3_)
                  {
                  }
                  addr108:
                  BindingManager.executeBindings(this,"startButton",this.startButton);
                  §§goto(addr114);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr114);
               }
               §§goto(addr98);
            }
            _loc1_.libNameLeft = "gui_popups_paperPopup";
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr66);
            }
            §§goto(addr98);
         }
         _loc1_.document = this;
         if(_loc2_ || _loc2_)
         {
            addr98:
            this.startButton = _loc1_;
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr108);
            }
            addr114:
            return _loc1_;
         }
         §§goto(addr66);
      }
      
      private function _EmergencyCleanupMiniLayer_DynamicPlusButton1_i() : DynamicPlusButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicPlusButton = new DynamicPlusButton();
         if(_loc3_)
         {
            _loc1_.width = 40;
            if(_loc3_ || _loc2_)
            {
               _loc1_.useConfirmation = true;
               if(!_loc2_)
               {
                  _loc1_.iconImageName = "dd_button_icon";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr115);
               }
               _loc1_.iconLibName = "gui_resources_icons";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.setStyle("skinClass",DynamicPlusButtonSkin);
                  if(!_loc2_)
                  {
                     _loc1_.addEventListener("mouseOver",this.__rcButton_mouseOver);
                     if(!_loc2_)
                     {
                        _loc1_.addEventListener("mouseOut",this.__rcButton_mouseOut);
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr115);
                  }
                  addr109:
                  BindingManager.executeBindings(this,"rcButton",this.rcButton);
                  §§goto(addr115);
               }
               addr99:
               _loc1_.document = this;
               if(_loc3_)
               {
                  §§goto(addr104);
               }
               §§goto(addr109);
            }
            §§goto(addr82);
         }
         _loc1_.id = "rcButton";
         if(!_loc2_)
         {
            addr82:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr99);
               }
            }
            addr104:
            this.rcButton = _loc1_;
            if(_loc3_)
            {
            }
            addr115:
            return _loc1_;
         }
         §§goto(addr99);
      }
      
      public function __rcButton_mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.startButton.visible = false;
            if(!(_loc2_ && Boolean(this)))
            {
               this.infoLabel.visible = true;
            }
         }
      }
      
      public function __rcButton_mouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.startButton.visible = true;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr43);
         }
         this.infoLabel.visible = false;
         addr43:
      }
      
      private function _EmergencyCleanupMiniLayer_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._EmergencyCleanupMiniLayer_BriskImageDynaLib5_c(),this._EmergencyCleanupMiniLayer_LocaLabel4_i()];
               if(_loc2_)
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
         }
         return _loc1_;
      }
      
      private function _EmergencyCleanupMiniLayer_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "bubble_small";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.top = -12;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.left = 0;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr73);
                  }
               }
            }
            _loc1_.mouseChildren = false;
            if(!_loc3_)
            {
               addr73:
               _loc1_.mouseEnabled = false;
               if(_loc3_)
               {
               }
               §§goto(addr83);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr83:
               _loc1_.document = this;
               return _loc1_;
            }
         }
         §§goto(addr73);
      }
      
      private function _EmergencyCleanupMiniLayer_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.text = "Dev: Awesome Headline";
            if(!_loc3_)
            {
               _loc1_.width = 436;
               if(!_loc3_)
               {
                  _loc1_.height = 34;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.styleName = "optionsLabel";
                        if(!_loc3_)
                        {
                           _loc1_.setStyle("textAlign","center");
                           if(_loc2_ || _loc3_)
                           {
                              _loc1_.setStyle("verticalAlign","middle");
                              if(_loc2_ || _loc3_)
                              {
                              }
                           }
                           §§goto(addr94);
                        }
                        _loc1_.setStyle("paddingRight",10);
                        if(_loc2_ || Boolean(this))
                        {
                           §§goto(addr94);
                        }
                     }
                  }
                  addr121:
                  this.flavourText = _loc1_;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr94);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr94);
               }
               §§goto(addr121);
            }
            BindingManager.executeBindings(this,"flavourText",this.flavourText);
            §§goto(addr94);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr121);
         }
         addr94:
         _loc1_.id = "flavourText";
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      public function ___EmergencyCleanupMiniLayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buildCosts() : List
      {
         return this._496408456buildCosts;
      }
      
      public function set buildCosts(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._496408456buildCosts;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._496408456buildCosts = param1;
                  if(_loc3_)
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
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildCosts",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get emergencyCleanupImage() : BriskImageDynaLib
      {
         return this._1602367816emergencyCleanupImage;
      }
      
      public function set emergencyCleanupImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1602367816emergencyCleanupImage;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1602367816emergencyCleanupImage = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"emergencyCleanupImage",_loc2_,param1));
                  }
               }
            }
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._800887486flavourText = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || _loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get header() : LocaLabel
      {
         return this._1221270899header;
      }
      
      public function set header(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1221270899header;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1221270899header = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoLabel() : LocaLabel
      {
         return this._1213523686infoLabel;
      }
      
      public function set infoLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1213523686infoLabel;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1213523686infoLabel = param1;
                  if(_loc4_ || Boolean(param1))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get neededGoods() : LocaLabel
      {
         return this._70621023neededGoods;
      }
      
      public function set neededGoods(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._70621023neededGoods;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._70621023neededGoods = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"neededGoods",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get rcButton() : DynamicPlusButton
      {
         return this._781580483rcButton;
      }
      
      public function set rcButton(param1:DynamicPlusButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._781580483rcButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._781580483rcButton = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc4_ && Boolean(this)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rcButton",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get startButton() : MultistateButton
      {
         return this._1943111220startButton;
      }
      
      public function set startButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1943111220startButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1943111220startButton = param1;
                  if(_loc3_ || Boolean(_loc2_))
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"startButton",_loc2_,param1));
         addr62:
      }
   }
}

