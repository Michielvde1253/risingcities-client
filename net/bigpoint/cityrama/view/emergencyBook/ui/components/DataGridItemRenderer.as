package net.bigpoint.cityrama.view.emergencyBook.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalListInfoVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.HGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class DataGridItemRenderer extends ItemRenderer implements IStateClient2
   {
      public static const ITEM_SELECTED:String = "itemSelected";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         ITEM_SELECTED = "itemSelected";
      }
      
      private var _1273130016_DataGridItemRenderer_HGroup1:HGroup;
      
      private var _398367733checkMark:BriskImageDynaLib;
      
      private var _1053257947countLabel:LocaLabel;
      
      private var _1215755049nameLabel:LocaLabel;
      
      private var _865160299professionIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ProfessionalListInfoVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function DataGridItemRenderer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(!(_loc1_ && Boolean(this)))
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.percentWidth = 100;
                  if(!(_loc1_ && Boolean(this)))
                  {
                     this.autoDrawBackground = false;
                     if(!(_loc1_ && _loc1_))
                     {
                        this.height = 33;
                        if(_loc1_ && Boolean(this))
                        {
                        }
                        §§goto(addr138);
                     }
                     states = [new State({
                        "name":"normal",
                        "overrides":[]
                     }),new State({
                        "name":"disabled",
                        "overrides":[]
                     }),new State({
                        "name":"selected",
                        "overrides":[new SetProperty().initializeFromObject({
                           "target":"_DataGridItemRenderer_HGroup1",
                           "name":"visible",
                           "value":true
                        })]
                     })];
                     addr97:
                     §§goto(addr138);
                  }
               }
               this.mxmlContent = [this._DataGridItemRenderer_HGroup1_i(),this._DataGridItemRenderer_HGroup2_c(),this._DataGridItemRenderer_BriskImageDynaLib6_c()];
               if(_loc1_ && Boolean(this))
               {
               }
               §§goto(addr138);
            }
         }
         this.currentState = "normal";
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr97);
         }
         addr138:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && Boolean(param1)))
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
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.data = param1;
            if(!_loc2_)
            {
               if(param1)
               {
                  if(_loc3_)
                  {
                     if(!RandomUtilities.isEqual(param1,this._data))
                     {
                        if(_loc2_)
                        {
                        }
                        addr64:
                        invalidateProperties();
                     }
                  }
                  addr54:
                  this._dataIsDirty = true;
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr64);
                  }
               }
               return;
            }
         }
         this._data = param1 as ProfessionalListInfoVo;
         if(!_loc2_)
         {
            §§goto(addr54);
         }
         §§goto(addr64);
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = false;
         if(_loc2_)
         {
            super.commitProperties();
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(this._dataIsDirty);
               if(!_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        this._dataIsDirty = false;
                        if(_loc2_)
                        {
                           §§push(this.professionIcon);
                           if(_loc2_)
                           {
                              §§pop().dynaBmpSourceName = this._data.specialisationGfxId.toString();
                              addr140:
                              addr141:
                              addr138:
                              if(!_loc3_)
                              {
                                 §§push(this.professionIcon);
                              }
                              this.countLabel.styleName = "operationCountLow";
                              if(_loc2_ || _loc3_)
                              {
                                 addr149:
                                 §§push(false);
                                 if(_loc2_)
                                 {
                                    _loc1_ = §§pop();
                                    if(_loc2_ || _loc3_)
                                    {
                                       addr167:
                                       §§push(this._data);
                                       if(_loc2_ || _loc3_)
                                       {
                                          if(§§pop().requiredDepartment == this._data.department)
                                          {
                                             if(_loc2_ || Boolean(this))
                                             {
                                                §§push(this._data);
                                                if(!_loc3_)
                                                {
                                                   §§push(§§pop().requiredSpecialisationId == this._data.specialisationId);
                                                   if(_loc2_ || _loc1_)
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc2_ || _loc3_)
                                                      {
                                                         if(!§§pop())
                                                         {
                                                            if(!_loc3_)
                                                            {
                                                               §§pop();
                                                               if(_loc3_ && _loc2_)
                                                               {
                                                               }
                                                            }
                                                            addr255:
                                                            if(§§pop())
                                                            {
                                                               if(_loc2_ || _loc3_)
                                                               {
                                                               }
                                                               addr283:
                                                               §§push(this.checkMark);
                                                               if(_loc2_)
                                                               {
                                                                  §§push("checkmark_green_small");
                                                                  if(_loc2_)
                                                                  {
                                                                     §§pop().dynaBmpSourceName = §§pop();
                                                                     if(_loc2_ || _loc3_)
                                                                     {
                                                                        addr298:
                                                                        §§push(this.nameLabel);
                                                                        if(_loc2_)
                                                                        {
                                                                           §§push("specialistNameGreen");
                                                                           if(_loc2_ || _loc3_)
                                                                           {
                                                                              §§pop().styleName = §§pop();
                                                                              if(_loc3_ && _loc1_)
                                                                              {
                                                                              }
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           addr334:
                                                                           §§push("specialistName");
                                                                        }
                                                                        §§pop().styleName = §§pop();
                                                                     }
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  addr328:
                                                                  §§push("checkmark_grey_small");
                                                               }
                                                               §§pop().dynaBmpSourceName = §§pop();
                                                               if(_loc3_)
                                                               {
                                                               }
                                                            }
                                                         }
                                                      }
                                                      addr242:
                                                      if(!§§pop())
                                                      {
                                                         if(_loc2_)
                                                         {
                                                            addr245:
                                                            §§pop();
                                                            if(_loc2_)
                                                            {
                                                               addr248:
                                                               §§push(this._data);
                                                            }
                                                            §§goto(addr298);
                                                         }
                                                      }
                                                      §§goto(addr255);
                                                   }
                                                }
                                             }
                                          }
                                       }
                                       addr251:
                                       addr250:
                                       addr252:
                                       §§push(§§pop().specialisationRank == 3);
                                       if(_loc2_)
                                       {
                                          §§goto(addr255);
                                       }
                                       addr271:
                                       _loc1_ = §§pop();
                                       if(_loc3_)
                                       {
                                       }
                                       §§goto(addr298);
                                    }
                                    §§push(true);
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       §§goto(addr271);
                                    }
                                    addr275:
                                    if(§§pop())
                                    {
                                       if(_loc2_ || Boolean(this))
                                       {
                                          §§goto(addr283);
                                       }
                                    }
                                    else
                                    {
                                       §§push(this.checkMark);
                                    }
                                    §§goto(addr328);
                                 }
                              }
                           }
                           §§push(LocaUtils);
                           §§push("rcl.professions");
                           §§push("rcl.professions.");
                           if(_loc2_)
                           {
                              §§push(§§pop() + this._data.specialisationLocaId.toString());
                           }
                           §§pop().toolTip = §§pop().getString(§§pop(),§§pop());
                           if(_loc2_)
                           {
                           }
                        }
                        §§goto(addr275);
                        §§push(_loc1_);
                     }
                     §§push(this.nameLabel);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§pop().text = this._data.name;
                        if(!_loc3_)
                        {
                           §§push(this.countLabel);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§pop().text = this._data.operationsLeft.toString();
                              if(_loc2_)
                              {
                                 §§push(this._data);
                                 if(_loc2_)
                                 {
                                    §§push(§§pop().operationsLeft);
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       §§push(0);
                                       if(_loc2_)
                                       {
                                          if(§§pop() > §§pop())
                                          {
                                             if(!(_loc3_ && _loc1_))
                                             {
                                                §§push(this.countLabel);
                                                if(!_loc2_)
                                                {
                                                   §§goto(addr140);
                                                }
                                                §§goto(addr141);
                                             }
                                             §§goto(addr298);
                                          }
                                          else
                                          {
                                             addEventListener(MouseEvent.CLICK,this.onOperationLowClick);
                                             if(!_loc3_)
                                             {
                                                §§goto(addr138);
                                             }
                                          }
                                       }
                                       addr238:
                                       §§push(§§pop() == §§pop());
                                       if(_loc3_)
                                       {
                                       }
                                       §§goto(addr245);
                                    }
                                    §§goto(addr251);
                                 }
                                 §§goto(addr250);
                              }
                              §§goto(addr167);
                           }
                           §§push("operationCount");
                           if(!_loc3_)
                           {
                              §§pop().styleName = §§pop();
                              if(!_loc3_)
                              {
                                 §§goto(addr149);
                              }
                           }
                           else
                           {
                              §§goto(addr140);
                           }
                           §§goto(addr140);
                        }
                        §§goto(addr248);
                     }
                     §§goto(addr334);
                  }
                  return;
               }
               §§goto(addr242);
               §§push(§§pop());
            }
            §§push(this._data);
            if(_loc2_)
            {
               §§push(§§pop().requiredSpecialisationRank);
               if(!_loc3_)
               {
                  §§push(1);
                  if(_loc2_ || _loc2_)
                  {
                     §§goto(addr238);
                  }
                  §§goto(addr252);
               }
            }
            §§goto(addr167);
         }
         §§goto(addr334);
         §§push(this.nameLabel);
      }
      
      public function get selectedItem() : *
      {
         return this._data;
      }
      
      private function onOperationLowClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            dispatchEvent(new Event(ITEM_SELECTED,true));
         }
      }
      
      private function _DataGridItemRenderer_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.gap = 0;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 99;
               if(_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_ || _loc3_)
                     {
                        _loc1_.alpha = 0.5;
                        if(_loc3_)
                        {
                        }
                        addr112:
                        if(!_loc1_.document)
                        {
                           if(!(_loc3_ && _loc3_))
                           {
                              addr129:
                              _loc1_.document = this;
                              if(_loc3_ && Boolean(this))
                              {
                              }
                           }
                           §§goto(addr144);
                        }
                        §§goto(addr139);
                     }
                  }
                  _loc1_.bottom = 2;
                  addr64:
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_ || _loc3_)
                     {
                        _loc1_.mxmlContent = [this._DataGridItemRenderer_BriskImageDynaLib1_c(),this._DataGridItemRenderer_BriskImageDynaLib2_c(),this._DataGridItemRenderer_BriskImageDynaLib3_c()];
                        if(_loc2_)
                        {
                        }
                        addr139:
                        this._DataGridItemRenderer_HGroup1 = _loc1_;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr144);
                     }
                     _loc1_.id = "_DataGridItemRenderer_HGroup1";
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr112);
                     }
                     addr144:
                     BindingManager.executeBindings(this,"_DataGridItemRenderer_HGroup1",this._DataGridItemRenderer_HGroup1);
                     return _loc1_;
                  }
                  §§goto(addr129);
               }
            }
            addr59:
            _loc1_.top = 2;
            if(!_loc3_)
            {
               §§goto(addr64);
            }
            §§goto(addr112);
         }
         _loc1_.visible = false;
         if(_loc2_)
         {
            §§goto(addr59);
         }
         §§goto(addr112);
      }
      
      private function _DataGridItemRenderer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
               if(_loc2_ || _loc2_)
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
                  }
               }
            }
            §§goto(addr71);
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _DataGridItemRenderer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr77);
            }
            addr74:
            _loc1_.document = this;
            §§goto(addr77);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               addr77:
               return _loc1_;
            }
         }
         §§goto(addr74);
      }
      
      private function _DataGridItemRenderer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr73:
                  _loc1_.document = this;
               }
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               §§goto(addr73);
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _DataGridItemRenderer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            _loc1_.mxmlContent = [this._DataGridItemRenderer_HGroup3_c(),this._DataGridItemRenderer_HGroup4_c(),this._DataGridItemRenderer_HGroup5_c()];
            §§goto(addr71);
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalAlign = "left";
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr71);
            }
            _loc1_.verticalCenter = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr71);
            }
         }
         addr71:
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr102);
         }
         _loc1_.document = this;
         addr102:
         return _loc1_;
      }
      
      private function _DataGridItemRenderer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.paddingLeft = 10;
            if(!_loc3_)
            {
               _loc1_.paddingRight = 5;
               if(_loc3_)
               {
               }
               addr80:
               _loc1_.document = this;
               §§goto(addr83);
            }
            addr51:
            _loc1_.width = 65;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._DataGridItemRenderer_BriskImageDynaLib4_i()];
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
               addr83:
               return _loc1_;
            }
            §§goto(addr80);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc2_)
         {
            _loc1_.horizontalAlign = "left";
            if(_loc2_)
            {
               §§goto(addr51);
            }
         }
         §§goto(addr80);
      }
      
      private function _DataGridItemRenderer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "icon_badges";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaSWFFileName = "gui_ui_emergencyDepartmentsIcons";
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr89);
            }
            §§goto(addr84);
         }
         _loc1_.id = "professionIcon";
         if(!(_loc2_ && Boolean(this)))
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
            addr84:
            this.professionIcon = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr89);
         }
         addr89:
         BindingManager.executeBindings(this,"professionIcon",this.professionIcon);
         return _loc1_;
      }
      
      private function _DataGridItemRenderer_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.paddingLeft = 10;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.paddingRight = 5;
                  if(_loc3_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.horizontalAlign = "left";
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.mxmlContent = [this._DataGridItemRenderer_LocaLabel1_i(),this._DataGridItemRenderer_BriskImageDynaLib5_i()];
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr96);
            }
            §§goto(addr93);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr93:
               _loc1_.document = this;
               §§goto(addr96);
            }
         }
         addr96:
         return _loc1_;
      }
      
      private function _DataGridItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(!_loc2_)
               {
                  _loc1_.text = "";
                  if(_loc3_)
                  {
                  }
               }
               addr57:
               _loc1_.id = "nameLabel";
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr104);
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr104);
            }
            this.nameLabel = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr104);
            }
            addr104:
            BindingManager.executeBindings(this,"nameLabel",this.nameLabel);
            return _loc1_;
         }
         _loc1_.styleName = "specialistName";
         if(_loc2_ && _loc2_)
         {
         }
         §§goto(addr57);
      }
      
      private function _DataGridItemRenderer_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "checkmark_green_small";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.id = "checkMark";
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  addr84:
                  BindingManager.executeBindings(this,"checkMark",this.checkMark);
               }
            }
            this.checkMark = _loc1_;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr84);
            }
         }
         return _loc1_;
      }
      
      private function _DataGridItemRenderer_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr85);
            }
            _loc1_.mxmlContent = [this._DataGridItemRenderer_LocaLabel2_i()];
            §§goto(addr56);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_ || Boolean(_loc1_))
         {
            addr56:
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr75:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr85);
                  }
               }
            }
            addr85:
            _loc1_.document = this;
            return _loc1_;
         }
         §§goto(addr75);
      }
      
      private function _DataGridItemRenderer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.maxDisplayedLines = 2;
            if(_loc3_)
            {
               _loc1_.text = "5";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.styleName = "operationCount";
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.id = "countLabel";
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr74);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr74);
            }
            §§goto(addr84);
         }
         BindingManager.executeBindings(this,"countLabel",this.countLabel);
         addr74:
         _loc1_.document = this;
         if(_loc3_ || Boolean(this))
         {
            addr84:
            this.countLabel = _loc1_;
            if(_loc3_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _DataGridItemRenderer_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr69);
         }
         _loc1_.dynaBmpSourceName = "quest_taskline";
         if(!_loc2_)
         {
            _loc1_.width = 450;
            if(_loc3_)
            {
            }
            §§goto(addr79);
         }
         _loc1_.bottom = 0;
         if(_loc3_ || _loc3_)
         {
            addr69:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  addr79:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      [Bindable(event="propertyChange")]
      public function get _DataGridItemRenderer_HGroup1() : HGroup
      {
         return this._1273130016_DataGridItemRenderer_HGroup1;
      }
      
      public function set _DataGridItemRenderer_HGroup1(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1273130016_DataGridItemRenderer_HGroup1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_DataGridItemRenderer_HGroup1",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._1273130016_DataGridItemRenderer_HGroup1 = param1;
         if(_loc4_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr65);
               }
            }
         }
         addr73:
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
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"checkMark",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._398367733checkMark = param1;
         if(_loc3_ || Boolean(_loc2_))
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
      public function get countLabel() : LocaLabel
      {
         return this._1053257947countLabel;
      }
      
      public function set countLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1053257947countLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"countLabel",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._1053257947countLabel = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§goto(addr53);
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get nameLabel() : LocaLabel
      {
         return this._1215755049nameLabel;
      }
      
      public function set nameLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1215755049nameLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"nameLabel",_loc2_,param1));
            }
            §§goto(addr50);
         }
         this._1215755049nameLabel = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr50:
            return;
         }
         §§goto(addr42);
      }
      
      [Bindable(event="propertyChange")]
      public function get professionIcon() : BriskImageDynaLib
      {
         return this._865160299professionIcon;
      }
      
      public function set professionIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._865160299professionIcon;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._865160299professionIcon = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"professionIcon",_loc2_,param1));
               }
            }
         }
      }
   }
}

