package net.bigpoint.cityrama.view.fieldInfoLayer.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.miniLayer.vo.ConstructionMiniLayerVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class BuildCostsComponent extends Group implements IStateClient2
   {
      private var _398367733checkMark:BriskImageDynaLib;
      
      private var _1229032395ddPriceLabel:LocaLabel;
      
      private var _607253902frameBG:BriskImageDynaLib;
      
      private var _1484033980goodContainer:Group;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _1478417739itemAmount:LocaLabel;
      
      private var _1229408559orLabel:LocaLabel;
      
      private var _717437366sellAmount:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ConstructionMiniLayerVo;
      
      private var _dataIsDirty:Boolean;
      
      public function BuildCostsComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
                  this.mxmlContent = [this._BuildCostsComponent_HGroup1_c()];
                  if(_loc1_ || _loc1_)
                  {
                  }
               }
               §§goto(addr76);
            }
            this.currentState = "normal";
            if(_loc2_)
            {
            }
            §§goto(addr76);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr76:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr43);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_)
            {
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
         addr43:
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
      
      public function set data(param1:ConstructionMiniLayerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_ || Boolean(this))
               {
                  this._dataIsDirty = true;
                  if(_loc2_ || Boolean(param1))
                  {
                     this._data = param1;
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr52);
         }
         invalidateProperties();
         addr52:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(this._dataIsDirty)
            {
               if(!(_loc2_ && _loc1_))
               {
                  this._dataIsDirty = false;
                  if(!_loc2_)
                  {
                     addr219:
                     §§push(this.image);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§push(this._data);
                        if(_loc1_ || Boolean(this))
                        {
                           addr71:
                           §§push(§§pop().assetImageName);
                           if(!_loc2_)
                           {
                              §§pop().dynaBmpSourceName = §§pop();
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 addr177:
                                 §§push(this.image);
                                 if(!(_loc2_ && _loc1_))
                                 {
                                    §§push(this._data);
                                 }
                                 §§pop().alpha = 1;
                                 if(_loc1_)
                                 {
                                    addr181:
                                    §§push(this.itemAmount);
                                    if(_loc1_)
                                    {
                                       §§push("color");
                                       if(_loc1_)
                                       {
                                          §§push(7303023);
                                          if(_loc1_ || Boolean(this))
                                          {
                                             §§pop().setStyle(§§pop(),§§pop());
                                             if(_loc1_)
                                             {
                                                addr199:
                                             }
                                             addr237:
                                             this.ddPriceLabel.text = this._data.realCurrencyCosts.toString();
                                             if(_loc2_ && Boolean(this))
                                             {
                                             }
                                          }
                                       }
                                       addr227:
                                       §§pop().setStyle(§§pop(),§§pop());
                                       if(!_loc2_)
                                       {
                                          §§goto(addr237);
                                       }
                                    }
                                    else
                                    {
                                       addr225:
                                       §§push("color");
                                    }
                                    §§goto(addr227);
                                    §§push(7303023);
                                 }
                              }
                           }
                           §§pop().dynaLibName = §§pop();
                           if(_loc1_ || _loc2_)
                           {
                              §§push(this.itemAmount);
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§pop().text = this._data.amountOwned.toString();
                                 if(_loc1_)
                                 {
                                    this.sellAmount.text = Math.abs(this._data.amountNeeded) + "x";
                                    if(_loc2_ && _loc1_)
                                    {
                                    }
                                    §§goto(addr181);
                                 }
                                 §§goto(addr199);
                              }
                              §§goto(addr225);
                           }
                           §§push(this.image);
                           if(!(_loc2_ && _loc1_))
                           {
                              §§goto(addr177);
                           }
                           §§goto(addr237);
                        }
                        §§goto(addr71);
                        §§push(§§pop().assetLibName);
                     }
                     §§pop().alpha = 0.5;
                     if(!_loc2_)
                     {
                        addr223:
                        §§goto(addr225);
                        §§push(this.itemAmount);
                     }
                     §§goto(addr237);
                  }
                  this.orLabel.text = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.expansion.or");
               }
               if(this._data.amountOwned >= this._data.amountNeeded)
               {
                  if(!_loc2_)
                  {
                     §§push(this.checkMark);
                     if(_loc1_ || _loc2_)
                     {
                        §§push("checkmark_green_small");
                        if(_loc1_)
                        {
                           §§pop().dynaBmpSourceName = §§pop();
                           if(_loc2_ && _loc1_)
                           {
                           }
                           addr217:
                           §§goto(addr219);
                           §§push(this.image);
                        }
                        §§goto(addr223);
                     }
                     addr203:
                     §§pop().dynaBmpSourceName = §§pop();
                     if(_loc2_)
                     {
                     }
                     §§goto(addr223);
                  }
                  §§push(this.frameBG);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push("needframe_bg_green");
                     if(_loc1_)
                     {
                        §§pop().dynaBmpSourceName = §§pop();
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§goto(addr71);
                        }
                        else
                        {
                           §§goto(addr217);
                        }
                     }
                     §§goto(addr237);
                  }
                  else
                  {
                     addr208:
                     §§push("needframe_bg_grey");
                  }
                  §§pop().dynaBmpSourceName = §§pop();
                  if(_loc1_ || _loc2_)
                  {
                     §§goto(addr217);
                  }
                  §§goto(addr237);
               }
               else
               {
                  §§push(this.checkMark);
               }
               §§goto(addr203);
               §§push("checkmark_grey_small");
            }
            return;
         }
         §§goto(addr208);
         §§push(this.frameBG);
      }
      
      private function _BuildCostsComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.width = 157;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.gap = 10;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     addr104:
                     _loc1_.document = this;
                  }
                  addr94:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        §§goto(addr104);
                     }
                  }
               }
               return _loc1_;
            }
         }
         _loc1_.mxmlContent = [this._BuildCostsComponent_HGroup2_c(),this._BuildCostsComponent_LocaLabel3_i(),this._BuildCostsComponent_HGroup4_c()];
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr94);
         }
         §§goto(addr104);
      }
      
      private function _BuildCostsComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.gap = 10;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
            }
            _loc1_.mxmlContent = [this._BuildCostsComponent_HGroup3_c()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr69);
            }
         }
         _loc1_.document = this;
         addr69:
         return _loc1_;
      }
      
      private function _BuildCostsComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.maxHeight = 83;
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._BuildCostsComponent_VGroup1_c()];
            if(_loc2_)
            {
            }
            §§goto(addr60);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr60:
               _loc1_.document = this;
               §§goto(addr63);
            }
         }
         addr63:
         return _loc1_;
      }
      
      private function _BuildCostsComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.maxHeight = 83;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.gap = 5;
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr90:
               _loc1_.document = this;
            }
            _loc1_.mxmlContent = [this._BuildCostsComponent_LocaLabel1_i(),this._BuildCostsComponent_Group2_i(),this._BuildCostsComponent_LocaLabel2_i()];
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr90);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _BuildCostsComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "sellAmountLabel";
            if(_loc3_)
            {
               _loc1_.id = "sellAmount";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr69);
               }
            }
         }
         this.sellAmount = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr69);
         }
         addr69:
         BindingManager.executeBindings(this,"sellAmount",this.sellAmount);
         return _loc1_;
      }
      
      private function _BuildCostsComponent_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.left = 0;
            if(!_loc2_)
            {
               _loc1_.width = 60;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.height = 52;
                  if(!_loc2_)
                  {
                     _loc1_.mxmlContent = [this._BuildCostsComponent_BriskImageDynaLib1_i(),this._BuildCostsComponent_BriskImageDynaLib2_i(),this._BuildCostsComponent_BriskImageDynaLib3_i()];
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr101);
               }
               §§goto(addr80);
            }
         }
         _loc1_.id = "goodContainer";
         if(_loc3_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr80:
                  _loc1_.document = this;
                  if(!(_loc2_ && _loc2_))
                  {
                     addr90:
                     this.goodContainer = _loc1_;
                     if(!_loc2_)
                     {
                        addr95:
                        BindingManager.executeBindings(this,"goodContainer",this.goodContainer);
                     }
                  }
                  §§goto(addr101);
               }
               addr101:
               return _loc1_;
            }
            §§goto(addr90);
         }
         §§goto(addr95);
      }
      
      private function _BuildCostsComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "needframe_bg_grey";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr95);
               }
               _loc1_.id = "frameBG";
               if(_loc3_)
               {
               }
               §§goto(addr95);
            }
            addr84:
            this.frameBG = _loc1_;
            if(!_loc2_)
            {
               addr89:
               BindingManager.executeBindings(this,"frameBG",this.frameBG);
            }
            §§goto(addr95);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr89);
            }
            addr95:
            return _loc1_;
         }
         §§goto(addr84);
      }
      
      private function _BuildCostsComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.maxWidth = 60;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.maxHeight = 52;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr130);
               }
               _loc1_.smoothing = true;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr124:
               BindingManager.executeBindings(this,"image",this.image);
               §§goto(addr130);
            }
            _loc1_.maintainAspectRation = true;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.id = "image";
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr130);
            }
            §§goto(addr109);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               addr109:
               _loc1_.document = this;
               if(!(_loc2_ && _loc3_))
               {
                  addr119:
                  this.image = _loc1_;
                  if(!_loc2_)
                  {
                     §§goto(addr124);
                  }
               }
               addr130:
               return _loc1_;
            }
            §§goto(addr124);
         }
         §§goto(addr119);
      }
      
      private function _BuildCostsComponent_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "checkmark_grey_small";
               if(_loc3_)
               {
               }
               §§goto(addr85);
            }
            _loc1_.top = 0;
            if(_loc3_)
            {
               _loc1_.right = 0;
               if(!_loc2_)
               {
                  _loc1_.id = "checkMark";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_ && Boolean(_loc1_))
                           {
                           }
                           §§goto(addr85);
                        }
                     }
                  }
               }
               this.checkMark = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr85);
            }
         }
         BindingManager.executeBindings(this,"checkMark",this.checkMark);
         addr85:
         return _loc1_;
      }
      
      private function _BuildCostsComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.styleName = "priceLabel";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.id = "itemAmount";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.document = this;
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               addr78:
               BindingManager.executeBindings(this,"itemAmount",this.itemAmount);
            }
            §§goto(addr84);
         }
         this.itemAmount = _loc1_;
         if(_loc2_)
         {
            §§goto(addr78);
         }
         addr84:
         return _loc1_;
      }
      
      private function _BuildCostsComponent_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(!_loc2_)
            {
               _loc1_.styleName = "expansionBlue";
               if(_loc3_)
               {
                  _loc1_.id = "orLabel";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                        addr79:
                        BindingManager.executeBindings(this,"orLabel",this.orLabel);
                     }
                  }
               }
               §§goto(addr85);
            }
         }
         this.orLabel = _loc1_;
         if(_loc3_)
         {
            §§goto(addr79);
         }
         addr85:
         return _loc1_;
      }
      
      private function _BuildCostsComponent_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.gap = 10;
            if(_loc2_)
            {
            }
            §§goto(addr37);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_)
         {
            addr37:
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._BuildCostsComponent_LocaLabel4_i(),this._BuildCostsComponent_BriskImageDynaLib4_c()];
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr68);
               }
            }
            §§goto(addr68);
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BuildCostsComponent_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.maxDisplayedLines = 1;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.styleName = "expansionGrey";
                  if(!_loc3_)
                  {
                     _loc1_.id = "ddPriceLabel";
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
                  §§goto(addr94);
               }
            }
            _loc1_.document = this;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr94);
         }
         this.ddPriceLabel = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"ddPriceLabel",this.ddPriceLabel);
         }
         addr94:
         return _loc1_;
      }
      
      private function _BuildCostsComponent_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_mm";
               if(_loc2_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get checkMark() : BriskImageDynaLib
      {
         return this._398367733checkMark;
      }
      
      public function set checkMark(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._398367733checkMark;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._398367733checkMark = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"checkMark",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get ddPriceLabel() : LocaLabel
      {
         return this._1229032395ddPriceLabel;
      }
      
      public function set ddPriceLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1229032395ddPriceLabel;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr67);
         }
         this._1229032395ddPriceLabel = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"ddPriceLabel",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get frameBG() : BriskImageDynaLib
      {
         return this._607253902frameBG;
      }
      
      public function set frameBG(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._607253902frameBG;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._607253902frameBG = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"frameBG",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get goodContainer() : Group
      {
         return this._1484033980goodContainer;
      }
      
      public function set goodContainer(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1484033980goodContainer;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            §§goto(addr73);
         }
         this._1484033980goodContainer = param1;
         if(_loc4_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(this))
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"goodContainer",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get image() : BriskImageDynaLib
      {
         return this._100313435image;
      }
      
      public function set image(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._100313435image;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._100313435image = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               addr70:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr70);
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemAmount() : LocaLabel
      {
         return this._1478417739itemAmount;
      }
      
      public function set itemAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1478417739itemAmount;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr63);
         }
         this._1478417739itemAmount = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemAmount",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get orLabel() : LocaLabel
      {
         return this._1229408559orLabel;
      }
      
      public function set orLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1229408559orLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1229408559orLabel = param1;
                  if(_loc3_ || Boolean(param1))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"orLabel",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get sellAmount() : LocaLabel
      {
         return this._717437366sellAmount;
      }
      
      public function set sellAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._717437366sellAmount;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._717437366sellAmount = param1;
                  if(!_loc4_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sellAmount",_loc2_,param1));
         addr62:
      }
   }
}

