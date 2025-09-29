package net.bigpoint.cityrama.view.miniLayer.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.assistants.vo.PatrolOptionVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class PatrolOptionsItemRenderer extends ItemRenderer
   {
      public static const PATROL_SELECTED:String = "PATROL_SELECTED";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || PatrolOptionsItemRenderer)
      {
         PATROL_SELECTED = "PATROL_SELECTED";
         if(_loc2_)
         {
         }
         §§goto(addr28);
      }
      
      public static const OPEN_TREASURY:String = "OPEN_TREASURY";
      
      addr28:
      
      private var _1443223590characterImg:BriskImageDynaLib;
      
      private var _1004941354currencyIcon:BriskImageDynaLib;
      
      private var _1221270899header:LocaLabel;
      
      private var _1161933810headerGroup:Group;
      
      private var _1914490085patrolIcon:BriskImageDynaLib;
      
      private var _1481293013priceLabel:LocaLabel;
      
      private var _198462964rateLabel:LocaLabel;
      
      private var _1569151597rightSide:VGroup;
      
      private var _1716002880selectBtn:MultistateButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:PatrolOptionVo;
      
      private var _isDirty:Boolean;
      
      public function PatrolOptionsItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
               §§goto(addr62);
            }
            this.autoDrawBackground = false;
            if(_loc1_)
            {
               this.minWidth = 385;
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr62);
         }
         this.mxmlContent = [this._PatrolOptionsItemRenderer_Group1_c()];
         addr62:
         this.minHeight = 194;
         if(_loc1_)
         {
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && _loc3_)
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
         if(!(_loc1_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(_loc1_ || _loc1_)
            {
               §§push(Boolean(this._data));
               if(!_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc1_ || _loc1_)
                     {
                     }
                  }
                  §§goto(addr56);
               }
               §§pop();
               if(!(_loc2_ && _loc2_))
               {
                  §§push(this._isDirty);
                  if(_loc1_ || _loc1_)
                  {
                     §§push(§§pop());
                  }
                  addr56:
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                        this._isDirty = false;
                        if(_loc1_)
                        {
                        }
                        addr248:
                        §§push(this.patrolIcon);
                        §§push("patrolIcon_");
                        if(!_loc2_)
                        {
                           §§push(§§pop() + this._data.gfxId);
                        }
                        §§pop().dynaBmpSourceName = §§pop();
                        if(_loc1_ || _loc2_)
                        {
                           addr272:
                           this.priceLabel.text = LocaUtils.getThousendSeperatedNumber(this._data.price);
                        }
                     }
                     §§push(this.header);
                     if(_loc1_ || _loc1_)
                     {
                        addr90:
                        §§push(this._data.name);
                        if(_loc1_)
                        {
                           §§pop().text = §§pop();
                           if(_loc2_ && Boolean(this))
                           {
                           }
                           addr166:
                           §§push(this.selectBtn);
                           if(!_loc2_)
                           {
                              addr224:
                              §§push(this._data);
                              if(!(_loc2_ && _loc2_))
                              {
                                 addr179:
                                 §§push(§§pop().affordable);
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§push(!§§pop());
                                    if(_loc1_)
                                    {
                                       §§pop().showPlus = §§pop();
                                       if(_loc1_ || Boolean(this))
                                       {
                                       }
                                    }
                                 }
                                 §§pop().showSparkle = §§pop();
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    addr220:
                                    §§push(this.selectBtn);
                                 }
                              }
                              §§pop().priceToConfirm = §§pop().price;
                              if(_loc1_ || Boolean(this))
                              {
                                 addr233:
                                 §§push(this.patrolIcon);
                                 if(!_loc2_)
                                 {
                                    §§push("gui_main_hud");
                                    if(!(_loc2_ && Boolean(this)))
                                    {
                                       §§pop().dynaLibName = §§pop();
                                       if(_loc1_)
                                       {
                                          §§goto(addr248);
                                       }
                                    }
                                 }
                                 §§goto(addr248);
                              }
                              §§goto(addr272);
                           }
                           §§goto(addr224);
                           §§push(this._data);
                        }
                        §§pop().addEventListener(§§pop(),this.headerCreationComplete);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           this.rateLabel.text = this._data.rateText;
                           if(_loc1_ || _loc2_)
                           {
                              §§push(this.selectBtn);
                              if(_loc1_ || Boolean(this))
                              {
                                 §§push(this._data);
                                 if(_loc1_)
                                 {
                                    §§push(§§pop().btnText);
                                    if(!_loc2_)
                                    {
                                       §§pop().label = §§pop();
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          §§push(this.selectBtn);
                                          if(_loc1_ || _loc2_)
                                          {
                                             §§push(this._data);
                                             if(!_loc2_)
                                             {
                                                §§push(§§pop().btnTooltip);
                                             }
                                          }
                                       }
                                    }
                                    §§pop().toolTip = §§pop();
                                    if(_loc1_ || Boolean(this))
                                    {
                                       §§goto(addr166);
                                    }
                                 }
                                 §§goto(addr179);
                              }
                              §§goto(addr166);
                           }
                           §§goto(addr220);
                        }
                     }
                     addr88:
                     §§goto(addr90);
                     §§push(FlexEvent.CREATION_COMPLETE);
                  }
                  return;
               }
               §§goto(addr233);
            }
            §§push(this.selectBtn);
            if(_loc1_)
            {
               §§push(this._data);
               if(_loc1_ || _loc2_)
               {
                  §§goto(addr179);
                  §§push(§§pop().affordable);
               }
               §§goto(addr224);
            }
            §§goto(addr166);
         }
         §§goto(addr88);
         §§push(this.header);
      }
      
      private function headerCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            addr121:
            addr122:
            §§push(this.header);
            if(_loc2_)
            {
               §§pop().removeEventListener(FlexEvent.CREATION_COMPLETE,this.headerCreationComplete);
               if(_loc3_)
               {
               }
               addr119:
               §§push(this.header);
            }
            §§pop().maxDisplayedLines = 2;
            §§goto(addr123);
         }
         §§push(this.header);
         if(!(_loc3_ && _loc3_))
         {
            §§push(118);
            if(!_loc3_)
            {
               §§pop().maxWidth = §§pop();
               if(!_loc3_)
               {
                  §§push(this.header);
                  if(_loc2_ || _loc3_)
                  {
                  }
                  addr90:
                  if(§§pop().height >= this.header.maxHeight)
                  {
                     if(_loc2_ || _loc2_)
                     {
                        addr105:
                        §§push(this.header);
                        if(!_loc3_)
                        {
                           §§goto(addr109);
                        }
                        §§goto(addr121);
                     }
                  }
               }
               §§goto(addr119);
            }
            §§goto(addr122);
         }
         §§push(§§pop().width >= this.header.maxWidth);
         if(!_loc3_)
         {
            if(!§§pop())
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr90);
         }
         §§pop();
         if(!(_loc3_ && _loc2_))
         {
            §§push(this.header);
            if(_loc2_)
            {
               §§goto(addr90);
            }
            addr109:
            §§pop().setStyle("fontSize",this.header.getStyle("fontSize") - 2);
            if(_loc2_)
            {
            }
            addr123:
            return;
         }
         §§goto(addr105);
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(this.selectBtn.showPlus)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr42:
            }
            else
            {
               dispatchEvent(new Event(PATROL_SELECTED,true,true));
            }
            §§goto(addr50);
         }
         dispatchEvent(new Event(OPEN_TREASURY,true,true));
         if(!_loc3_)
         {
            §§goto(addr42);
         }
         addr50:
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            §§push(param1 is PatrolOptionVo);
            if(!_loc3_)
            {
               if(§§pop())
               {
                  addr50:
                  if(_loc2_)
                  {
                     §§push(RandomUtilities.isEqual(PatrolOptionVo(param1),this._data));
                  }
                  this._data = param1 as PatrolOptionVo;
                  if(_loc2_ || _loc3_)
                  {
                     this._isDirty = true;
                     if(_loc2_ || Boolean(param1))
                     {
                     }
                  }
                  invalidateProperties();
               }
            }
            if(!§§pop())
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr50);
               }
            }
         }
      }
      
      public function get assistConfigId() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this._data);
            if(_loc1_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               return -1;
            }
            §§goto(addr41);
         }
         addr41:
         this._data;
         return §§pop().configId;
      }
      
      private function _PatrolOptionsItemRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._PatrolOptionsItemRenderer_BriskImageDynaLib1_c(),this._PatrolOptionsItemRenderer_HGroup1_c()];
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
         return _loc1_;
      }
      
      private function _PatrolOptionsItemRenderer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "paper_quadrille_big";
               if(_loc3_)
               {
               }
               §§goto(addr64);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               §§goto(addr64);
            }
         }
         addr64:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _PatrolOptionsItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.percentWidth = 100;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr100);
                  }
                  addr97:
                  _loc1_.document = this;
                  §§goto(addr100);
               }
               addr83:
               _loc1_.mxmlContent = [this._PatrolOptionsItemRenderer_Group2_c(),this._PatrolOptionsItemRenderer_VGroup1_i()];
               if(_loc2_)
               {
                  §§goto(addr92);
               }
               §§goto(addr97);
            }
         }
         _loc1_.gap = 0;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr83);
         }
         addr92:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
            }
         }
         addr100:
         return _loc1_;
      }
      
      private function _PatrolOptionsItemRenderer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._PatrolOptionsItemRenderer_BriskImageDynaLib2_c(),this._PatrolOptionsItemRenderer_BriskImageDynaLib3_i(),this._PatrolOptionsItemRenderer_HGroup2_c()];
               if(_loc2_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _PatrolOptionsItemRenderer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "rewardcomponentPriceBg_big";
               if(_loc3_)
               {
                  _loc1_.width = 111;
                  if(!_loc2_)
                  {
                     _loc1_.top = 115;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.left = 13;
                        if(!_loc2_)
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
            }
         }
         return _loc1_;
      }
      
      private function _PatrolOptionsItemRenderer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_giver_52004";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.top = 10;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr83);
               }
               _loc1_.id = "characterImg";
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr88);
            }
            addr78:
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr83);
            }
            §§goto(addr88);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr78);
            }
            §§goto(addr88);
         }
         addr83:
         this.characterImg = _loc1_;
         if(!_loc3_)
         {
            addr88:
            BindingManager.executeBindings(this,"characterImg",this.characterImg);
         }
         return _loc1_;
      }
      
      private function _PatrolOptionsItemRenderer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr87);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc2_ || _loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
            }
            §§goto(addr92);
         }
         _loc1_.gap = 10;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.paddingTop = 140;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._PatrolOptionsItemRenderer_BriskImageDynaLib4_i(),this._PatrolOptionsItemRenderer_LocaLabel1_i()];
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr92);
         }
         addr87:
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr92:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _PatrolOptionsItemRenderer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "rc_icon_small";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaLibName = "gui_resources_icons";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.id = "currencyIcon";
                  if(!(_loc2_ && _loc2_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                  }
               }
               addr84:
               this.currencyIcon = _loc1_;
               if(_loc3_)
               {
                  addr89:
                  BindingManager.executeBindings(this,"currencyIcon",this.currencyIcon);
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr84);
         }
         §§goto(addr89);
      }
      
      private function _PatrolOptionsItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "DataGridStatisticNames";
            if(!_loc3_)
            {
               _loc1_.id = "priceLabel";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc3_)
                     {
                     }
                     §§goto(addr79);
                  }
               }
               §§goto(addr68);
            }
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            addr68:
            this.priceLabel = _loc1_;
            if(_loc2_)
            {
               addr73:
               BindingManager.executeBindings(this,"priceLabel",this.priceLabel);
            }
            addr79:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _PatrolOptionsItemRenderer_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 227;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                  }
                  addr77:
                  _loc1_.id = "rightSide";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr115);
               }
               this.rightSide = _loc1_;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr115);
            }
            BindingManager.executeBindings(this,"rightSide",this.rightSide);
            §§goto(addr115);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc2_)
         {
            _loc1_.gap = 20;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.mxmlContent = [this._PatrolOptionsItemRenderer_Group3_i(),this._PatrolOptionsItemRenderer_LocaLabel3_i(),this._PatrolOptionsItemRenderer_MultistateButton1_i()];
               if(_loc2_)
               {
               }
               addr115:
               return _loc1_;
            }
         }
         §§goto(addr77);
      }
      
      private function _PatrolOptionsItemRenderer_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._PatrolOptionsItemRenderer_HGroup3_c(),this._PatrolOptionsItemRenderer_BriskImageDynaLib8_i(),this._PatrolOptionsItemRenderer_HGroup4_c()];
            if(_loc3_)
            {
               _loc1_.id = "headerGroup";
               if(_loc2_)
               {
               }
               addr80:
               BindingManager.executeBindings(this,"headerGroup",this.headerGroup);
            }
            §§goto(addr86);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr80);
         }
         this.headerGroup = _loc1_;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr80);
         }
         addr86:
         return _loc1_;
      }
      
      private function _PatrolOptionsItemRenderer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
               _loc1_.width = 227;
               if(_loc3_)
               {
               }
               addr46:
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.height = 30;
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContent = [this._PatrolOptionsItemRenderer_BriskImageDynaLib5_c(),this._PatrolOptionsItemRenderer_BriskImageDynaLib6_c(),this._PatrolOptionsItemRenderer_BriskImageDynaLib7_c()];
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
                  §§goto(addr87);
               }
            }
            _loc1_.horizontalAlign = "center";
            if(!_loc3_)
            {
               §§goto(addr46);
            }
         }
         _loc1_.document = this;
         addr87:
         return _loc1_;
      }
      
      private function _PatrolOptionsItemRenderer_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr58);
         }
         _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               addr58:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr68:
                     _loc1_.document = this;
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr68);
      }
      
      private function _PatrolOptionsItemRenderer_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc3_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr68:
               _loc1_.document = this;
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr68);
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _PatrolOptionsItemRenderer_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            addr58:
            _loc1_.document = this;
            §§goto(addr61);
         }
         _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               addr61:
               return _loc1_;
            }
         }
         §§goto(addr58);
      }
      
      private function _PatrolOptionsItemRenderer_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.top = -5;
               if(!_loc3_)
               {
                  _loc1_.left = 10;
                  if(!_loc3_)
                  {
                     _loc1_.id = "patrolIcon";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr83);
                  }
                  §§goto(addr68);
               }
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr68:
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr83);
                  }
               }
            }
         }
         this.patrolIcon = _loc1_;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr83);
         }
         addr83:
         BindingManager.executeBindings(this,"patrolIcon",this.patrolIcon);
         return _loc1_;
      }
      
      private function _PatrolOptionsItemRenderer_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 33;
               if(!_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr89);
                  }
                  addr76:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr89);
               }
               _loc1_.document = this;
               §§goto(addr89);
            }
         }
         _loc1_.mxmlContent = [this._PatrolOptionsItemRenderer_LocaLabel2_i()];
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr76);
         }
         addr89:
         return _loc1_;
      }
      
      private function _PatrolOptionsItemRenderer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.styleName = "eventName";
            if(!_loc3_)
            {
               _loc1_.maxHeight = 30;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.id = "header";
                  if(_loc2_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     addr73:
                     this.header = _loc1_;
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        BindingManager.executeBindings(this,"header",this.header);
                     }
                  }
               }
               _loc1_.document = this;
               if(!_loc3_)
               {
                  §§goto(addr73);
               }
            }
         }
         return _loc1_;
      }
      
      private function _PatrolOptionsItemRenderer_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 90;
            if(_loc3_)
            {
               _loc1_.styleName = "postitBlueHeaderBig";
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr79);
            }
            addr62:
            _loc1_.document = this;
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr79);
            }
            §§goto(addr89);
         }
         _loc1_.id = "rateLabel";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr62);
               }
            }
         }
         addr79:
         this.rateLabel = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            addr89:
            BindingManager.executeBindings(this,"rateLabel",this.rateLabel);
         }
         return _loc1_;
      }
      
      private function _PatrolOptionsItemRenderer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.width = 204;
            if(_loc2_)
            {
            }
            addr49:
            _loc1_.id = "selectBtn";
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     addr81:
                     BindingManager.executeBindings(this,"selectBtn",this.selectBtn);
                  }
                  §§goto(addr87);
               }
            }
            §§goto(addr76);
         }
         _loc1_.useConfirmation = true;
         if(!_loc2_)
         {
            _loc1_.addEventListener("click",this.__selectBtn_click);
            if(_loc2_ && _loc3_)
            {
            }
            addr76:
            this.selectBtn = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr81);
            }
            addr87:
            return _loc1_;
         }
         §§goto(addr49);
      }
      
      public function __selectBtn_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.onSelect(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get characterImg() : BriskImageDynaLib
      {
         return this._1443223590characterImg;
      }
      
      public function set characterImg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1443223590characterImg;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"characterImg",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1443223590characterImg = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr63:
            return;
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get currencyIcon() : BriskImageDynaLib
      {
         return this._1004941354currencyIcon;
      }
      
      public function set currencyIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1004941354currencyIcon;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1004941354currencyIcon = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"currencyIcon",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || _loc3_)
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get header() : LocaLabel
      {
         return this._1221270899header;
      }
      
      public function set header(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1221270899header;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1221270899header = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get headerGroup() : Group
      {
         return this._1161933810headerGroup;
      }
      
      public function set headerGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1161933810headerGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this._1161933810headerGroup = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && _loc3_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerGroup",_loc2_,param1));
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get patrolIcon() : BriskImageDynaLib
      {
         return this._1914490085patrolIcon;
      }
      
      public function set patrolIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1914490085patrolIcon;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1914490085patrolIcon = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"patrolIcon",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get priceLabel() : LocaLabel
      {
         return this._1481293013priceLabel;
      }
      
      public function set priceLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1481293013priceLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"priceLabel",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1481293013priceLabel = param1;
         if(_loc4_ || Boolean(param1))
         {
            §§goto(addr49);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get rateLabel() : LocaLabel
      {
         return this._198462964rateLabel;
      }
      
      public function set rateLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._198462964rateLabel;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rateLabel",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._198462964rateLabel = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  §§goto(addr65);
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get rightSide() : VGroup
      {
         return this._1569151597rightSide;
      }
      
      public function set rightSide(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1569151597rightSide;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1569151597rightSide = param1;
                  if(!_loc4_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rightSide",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get selectBtn() : MultistateButton
      {
         return this._1716002880selectBtn;
      }
      
      public function set selectBtn(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1716002880selectBtn;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr54:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"selectBtn",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1716002880selectBtn = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         §§goto(addr54);
      }
   }
}

