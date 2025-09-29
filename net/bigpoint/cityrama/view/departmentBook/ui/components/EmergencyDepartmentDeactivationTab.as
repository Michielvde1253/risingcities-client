package net.bigpoint.cityrama.view.departmentBook.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class EmergencyDepartmentDeactivationTab extends Group
   {
      public static const STATE_DEACTIVATED:String = "STATE_DEACTIVATED";
      
      public static const STATE_ACTIVE_EMERGENCY_RUNNING:String = "STATE_ACTIVE_EMERGENCY_RUNNING";
      
      public static const EVENT_DEACTIVATE_EMERGENCIES:String = "EVENT_DEACTIVATE_EMERGENCIES";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         STATE_DEACTIVATED = "STATE_DEACTIVATED";
         if(_loc2_)
         {
         }
         addr43:
         EVENT_DEACTIVATE_EMERGENCIES = "EVENT_DEACTIVATE_EMERGENCIES";
         §§goto(addr46);
      }
      
      public static const STATE_ACTIVE:String = "STATE_ACTIVE";
      
      if(_loc2_ || _loc2_)
      {
         STATE_ACTIVE_EMERGENCY_RUNNING = "STATE_ACTIVE_EMERGENCY_RUNNING";
         if(_loc1_)
         {
         }
         addr46:
         return;
      }
      §§goto(addr43);
      
      private var _1682553352bottomText:LocaLabel;
      
      private var _1256794519deactivationButton:MultistateButton;
      
      private var _1166031975headerLabel:LocaLabel;
      
      private var _1139881950topText:LocaLabel;
      
      private var _481019159warningText:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:String;
      
      private var _isDirty:Boolean;
      
      public function EmergencyDepartmentDeactivationTab()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
            if(!(_loc1_ && _loc1_))
            {
               mx_internal::_document = this;
               if(_loc2_ || Boolean(this))
               {
               }
               addr68:
               this.percentHeight = 100;
               if(_loc2_)
               {
               }
               §§goto(addr86);
            }
            §§goto(addr73);
         }
         this.percentWidth = 100;
         if(!(_loc1_ && Boolean(this)))
         {
            §§goto(addr68);
         }
         addr73:
         this.mxmlContent = [this._EmergencyDepartmentDeactivationTab_BlueBarComponent1_c(),this._EmergencyDepartmentDeactivationTab_BriskImageDynaLib1_c(),this._EmergencyDepartmentDeactivationTab_HGroup1_c(),this._EmergencyDepartmentDeactivationTab_VGroup1_c(),this._EmergencyDepartmentDeactivationTab_BriskImageDynaLib2_c()];
         addr86:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(param1))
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(Boolean(this._data));
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr47);
               }
               §§pop();
               if(!_loc2_)
               {
                  §§push(this._isDirty);
                  if(_loc3_)
                  {
                     §§goto(addr46);
                  }
                  addr47:
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                     addr46:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                     addr60:
                     §§push(this.deactivationButton);
                     if(_loc3_ || _loc1_)
                     {
                        §§push(LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.deactivation.button.capital"));
                        if(_loc3_)
                        {
                           §§pop().label = §§pop();
                           if(_loc3_)
                           {
                              §§push(this.deactivationButton);
                              if(!_loc2_)
                              {
                                 §§push(LocaUtils.getString("rcl.tooltips.departmentBook","rcl.tooltips.departmentBook.deactivation.button"));
                              }
                           }
                        }
                        §§pop().toolTip = §§pop();
                        if(!(_loc2_ && _loc2_))
                        {
                           addr94:
                           §§push(this.deactivationButton);
                        }
                     }
                     §§pop().enabled = false;
                     if(_loc3_)
                     {
                     }
                     var _loc1_:* = this._data;
                     addr111:
                     if(_loc3_)
                     {
                        §§push(STATE_ACTIVE);
                        if(!_loc2_)
                        {
                           §§push(_loc1_);
                           if(!_loc2_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc2_)
                                 {
                                    §§push(0);
                                    if(_loc2_)
                                    {
                                       addr369:
                                    }
                                 }
                                 addr386:
                                 switch(§§pop())
                                 {
                                    case 0:
                                       §§push(this.headerLabel);
                                       if(!(_loc2_ && _loc3_))
                                       {
                                          §§push(LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.deactivation.header.active.capital"));
                                          if(!(_loc2_ && Boolean(_loc1_)))
                                          {
                                             §§pop().text = §§pop();
                                             if(!(_loc2_ && _loc3_))
                                             {
                                                §§push(this.topText);
                                                if(!(_loc2_ && _loc2_))
                                                {
                                                   §§push(LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.deactivation.explanationText.top.active"));
                                                   if(!_loc2_)
                                                   {
                                                      §§pop().text = §§pop();
                                                      if(!_loc2_)
                                                      {
                                                         §§push(this.bottomText);
                                                         if(!_loc2_)
                                                         {
                                                            §§push(LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.deactivation.explanationText.bottom.active"));
                                                            if(!_loc2_)
                                                            {
                                                               §§pop().text = §§pop();
                                                               if(!_loc2_)
                                                               {
                                                                  this.deactivationButton.enabled = true;
                                                                  if(!_loc2_)
                                                                  {
                                                                     break;
                                                                  }
                                                               }
                                                            }
                                                            addr311:
                                                            §§pop().text = §§pop();
                                                            if(_loc3_ || Boolean(this))
                                                            {
                                                            }
                                                            break;
                                                         }
                                                         addr307:
                                                         §§goto(addr311);
                                                         §§push(LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.deactivation.explanationText.bottom.inactive"));
                                                      }
                                                      else
                                                      {
                                                         addr269:
                                                         this.warningText.visible = _loc1_ = true;
                                                         this.warningText.includeInLayout = _loc1_;
                                                         addr267:
                                                         if(_loc3_ || _loc1_)
                                                         {
                                                            addr285:
                                                            break;
                                                         }
                                                      }
                                                      addr305:
                                                      §§goto(addr307);
                                                      §§push(this.bottomText);
                                                   }
                                                }
                                                else
                                                {
                                                   addr219:
                                                   §§push(LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.deactivation.explanationText.top.active"));
                                                   if(!_loc2_)
                                                   {
                                                      §§pop().text = §§pop();
                                                      if(!_loc2_)
                                                      {
                                                         §§push(this.bottomText);
                                                         if(_loc3_ || _loc3_)
                                                         {
                                                            §§push(LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.deactivation.explanationText.bottom.active"));
                                                            if(_loc3_)
                                                            {
                                                               §§pop().text = §§pop();
                                                               if(_loc3_ || _loc3_)
                                                               {
                                                                  §§push(this.warningText);
                                                                  if(_loc3_)
                                                                  {
                                                                     §§pop().text = LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.deactivation.blockedText");
                                                                     if(_loc3_ || _loc2_)
                                                                     {
                                                                        §§goto(addr267);
                                                                     }
                                                                     §§goto(addr285);
                                                                  }
                                                                  §§goto(addr269);
                                                               }
                                                            }
                                                            §§goto(addr311);
                                                         }
                                                         §§goto(addr307);
                                                      }
                                                   }
                                                }
                                                addr302:
                                                §§pop().text = §§pop();
                                                if(_loc3_)
                                                {
                                                   §§goto(addr305);
                                                }
                                             }
                                             break;
                                          }
                                          addr207:
                                          §§pop().text = §§pop();
                                          if(!(_loc2_ && _loc3_))
                                          {
                                             §§push(this.topText);
                                             if(!_loc2_)
                                             {
                                                §§goto(addr219);
                                             }
                                             else
                                             {
                                                addr298:
                                                §§push(LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.deactivation.explanationText.top.inactive"));
                                             }
                                             §§goto(addr302);
                                          }
                                       }
                                       else
                                       {
                                          addr293:
                                          §§pop().text = LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.deactivation.header.inactive.capital");
                                          addr289:
                                          if(!_loc2_)
                                          {
                                             §§goto(addr298);
                                             §§push(this.topText);
                                          }
                                       }
                                       addr319:
                                       break;
                                    case 1:
                                       §§push(this.headerLabel);
                                       if(!(_loc2_ && _loc3_))
                                       {
                                          §§push(LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.deactivation.header.active.capital"));
                                          if(!(_loc2_ && _loc1_))
                                          {
                                             §§goto(addr207);
                                          }
                                          §§goto(addr319);
                                       }
                                       else
                                       {
                                          §§goto(addr289);
                                       }
                                    case 2:
                                       §§goto(addr293);
                                       §§push(this.headerLabel);
                                 }
                              }
                              else
                              {
                                 §§push(STATE_ACTIVE_EMERGENCY_RUNNING);
                                 if(!_loc2_)
                                 {
                                    §§push(_loc1_);
                                    if(_loc3_ || Boolean(this))
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc3_ || _loc3_)
                                          {
                                             §§push(1);
                                             if(!_loc2_)
                                             {
                                                §§goto(addr369);
                                             }
                                          }
                                          §§goto(addr386);
                                       }
                                       else
                                       {
                                          §§push(STATE_DEACTIVATED);
                                       }
                                    }
                                 }
                              }
                           }
                           addr372:
                           if(§§pop() !== §§pop())
                           {
                              §§push(3);
                           }
                           §§goto(addr386);
                        }
                        §§goto(addr372);
                        §§push(_loc1_);
                     }
                     §§push(2);
                     if(_loc2_ && _loc3_)
                     {
                     }
                     §§goto(addr386);
                     addr111:
                  }
                  return;
               }
               §§goto(addr111);
            }
            this.warningText.includeInLayout = this.warningText.visible = false;
            §§goto(addr111);
         }
         this._isDirty = false;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr60);
         }
         §§goto(addr94);
      }
      
      public function set data(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_ || _loc2_)
               {
                  this._data = param1;
                  if(_loc3_)
                  {
                  }
               }
               this._isDirty = true;
               if(_loc3_)
               {
               }
            }
            §§goto(addr53);
         }
         invalidateProperties();
         addr53:
      }
      
      private function handleDeactivationClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.deactivationButton.enabled = false;
            if(_loc1_)
            {
            }
            §§goto(addr29);
         }
         dispatchEvent(new Event(EVENT_DEACTIVATE_EMERGENCIES,true,true));
         addr29:
      }
      
      private function _EmergencyDepartmentDeactivationTab_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr87);
         }
         _loc1_.height = 38;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.left = 20;
               if(_loc3_)
               {
               }
               addr84:
               _loc1_.document = this;
            }
            §§goto(addr87);
         }
         _loc1_.right = 20;
         if(!_loc2_)
         {
            _loc1_.top = 5;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr84);
            }
         }
         addr87:
         return _loc1_;
      }
      
      private function _EmergencyDepartmentDeactivationTab_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_icon_attention";
               if(_loc3_ || _loc3_)
               {
               }
               addr64:
               _loc1_.top = -10;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr82);
               }
            }
            §§goto(addr79);
         }
         _loc1_.left = 16;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr64);
         }
         addr79:
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _EmergencyDepartmentDeactivationTab_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc3_)
                  {
                     _loc1_.height = 38;
                     if(!_loc3_)
                     {
                        _loc1_.top = 5;
                        if(!_loc3_)
                        {
                           _loc1_.left = 54;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  addr105:
                  _loc1_.document = this;
               }
               §§goto(addr108);
            }
            _loc1_.mxmlContent = [this._EmergencyDepartmentDeactivationTab_LocaLabel1_i()];
            addr76:
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr95);
            }
            §§goto(addr105);
         }
         _loc1_.right = 220;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr76);
         }
         addr95:
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
            }
         }
         addr108:
         return _loc1_;
      }
      
      private function _EmergencyDepartmentDeactivationTab_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "StatusBarStyleright";
            if(_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(!_loc3_)
                  {
                     _loc1_.id = "headerLabel";
                     if(_loc2_ || _loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                           §§goto(addr84);
                        }
                     }
                  }
               }
               addr73:
               this.headerLabel = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr84);
            }
            BindingManager.executeBindings(this,"headerLabel",this.headerLabel);
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr73);
         }
         addr84:
         return _loc1_;
      }
      
      private function _EmergencyDepartmentDeactivationTab_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.top = 54;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.left = 24;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.right = 230;
                  if(!_loc2_)
                  {
                     _loc1_.height = 280;
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.percentWidth = 100;
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                        _loc1_.mxmlContent = [this._EmergencyDepartmentDeactivationTab_HGroup2_c(),this._EmergencyDepartmentDeactivationTab_HGroup3_c(),this._EmergencyDepartmentDeactivationTab_Group2_c(),this._EmergencyDepartmentDeactivationTab_MultistateButton1_i(),this._EmergencyDepartmentDeactivationTab_Group3_c(),this._EmergencyDepartmentDeactivationTab_HGroup4_c()];
                        addr87:
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                     §§goto(addr124);
                  }
                  §§goto(addr82);
               }
            }
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               addr82:
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  §§goto(addr87);
               }
               §§goto(addr124);
            }
            §§goto(addr121);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr121:
               _loc1_.document = this;
               §§goto(addr124);
            }
         }
         addr124:
         return _loc1_;
      }
      
      private function _EmergencyDepartmentDeactivationTab_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.height = 90;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr74);
            }
            §§goto(addr57);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc2_)
         {
            addr57:
            _loc1_.horizontalAlign = "center";
            if(!(_loc2_ && _loc3_))
            {
               addr74:
               _loc1_.mxmlContent = [this._EmergencyDepartmentDeactivationTab_LocaLabel2_i()];
               if(_loc3_)
               {
                  addr81:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr94);
               }
               _loc1_.document = this;
               §§goto(addr94);
            }
            addr94:
            return _loc1_;
         }
         §§goto(addr81);
      }
      
      private function _EmergencyDepartmentDeactivationTab_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.styleName = "twelveDarkCenter";
            if(!_loc3_)
            {
               _loc1_.percentWidth = 90;
               if(_loc2_)
               {
               }
               addr88:
               BindingManager.executeBindings(this,"topText",this.topText);
               §§goto(addr94);
            }
            addr61:
            _loc1_.document = this;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr78);
            }
            §§goto(addr88);
         }
         _loc1_.id = "topText";
         if(_loc2_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc2_)
               {
               }
            }
            addr78:
            this.topText = _loc1_;
            if(_loc2_ || _loc2_)
            {
            }
            addr94:
            return _loc1_;
         }
         §§goto(addr61);
      }
      
      private function _EmergencyDepartmentDeactivationTab_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.height = 90;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               _loc1_.horizontalAlign = "center";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            _loc1_.mxmlContent = [this._EmergencyDepartmentDeactivationTab_LocaLabel3_i()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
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
      
      private function _EmergencyDepartmentDeactivationTab_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.styleName = "twelveBlueCenter";
            if(_loc3_)
            {
               _loc1_.percentWidth = 90;
               if(_loc3_)
               {
                  _loc1_.id = "bottomText";
                  if(_loc2_)
                  {
                  }
                  addr79:
                  BindingManager.executeBindings(this,"bottomText",this.bottomText);
               }
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr79);
               }
            }
            this.bottomText = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr79);
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyDepartmentDeactivationTab_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.height = 5;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr40);
         }
         _loc1_.document = this;
         addr40:
         return _loc1_;
      }
      
      private function _EmergencyDepartmentDeactivationTab_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 200;
            if(_loc3_ || Boolean(this))
            {
            }
            addr86:
            this.deactivationButton = _loc1_;
            if(_loc3_ || _loc2_)
            {
               addr96:
               BindingManager.executeBindings(this,"deactivationButton",this.deactivationButton);
            }
            §§goto(addr102);
         }
         _loc1_.enabled = false;
         if(_loc3_)
         {
            _loc1_.addEventListener("click",this.__deactivationButton_click);
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "deactivationButton";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                        addr102:
                        return _loc1_;
                     }
                  }
               }
               §§goto(addr96);
            }
         }
         §§goto(addr86);
      }
      
      public function __deactivationButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.handleDeactivationClick();
         }
      }
      
      private function _EmergencyDepartmentDeactivationTab_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.height = 5;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr46);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr46);
            }
         }
         addr46:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencyDepartmentDeactivationTab_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.height = 50;
               if(_loc3_)
               {
               }
               §§goto(addr79);
            }
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._EmergencyDepartmentDeactivationTab_LocaLabel4_i()];
                  if(_loc3_)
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
            §§goto(addr79);
         }
         _loc1_.document = this;
         addr79:
         return _loc1_;
      }
      
      private function _EmergencyDepartmentDeactivationTab_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "twelveRedCenter";
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc3_)
               {
                  _loc1_.includeInLayout = false;
                  if(!_loc3_)
                  {
                     _loc1_.visible = false;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr66);
               }
            }
            addr56:
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  addr66:
                  _loc1_.document = this;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr83:
                     this.warningText = _loc1_;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     §§goto(addr99);
                  }
                  BindingManager.executeBindings(this,"warningText",this.warningText);
                  addr99:
                  return _loc1_;
               }
            }
            §§goto(addr83);
         }
         _loc1_.id = "warningText";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr56);
         }
         §§goto(addr83);
      }
      
      private function _EmergencyDepartmentDeactivationTab_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "char_emergencyOff";
               if(_loc3_)
               {
                  _loc1_.right = 30;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         _loc1_.top = -10;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr77);
         }
         _loc1_.document = this;
         addr77:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get bottomText() : LocaLabel
      {
         return this._1682553352bottomText;
      }
      
      public function set bottomText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1682553352bottomText;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1682553352bottomText = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomText",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     §§goto(addr54);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get deactivationButton() : MultistateButton
      {
         return this._1256794519deactivationButton;
      }
      
      public function set deactivationButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1256794519deactivationButton;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"deactivationButton",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1256794519deactivationButton = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  §§goto(addr55);
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get headerLabel() : LocaLabel
      {
         return this._1166031975headerLabel;
      }
      
      public function set headerLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1166031975headerLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1166031975headerLabel = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerLabel",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get topText() : LocaLabel
      {
         return this._1139881950topText;
      }
      
      public function set topText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1139881950topText;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1139881950topText = param1;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topText",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get warningText() : LocaLabel
      {
         return this._481019159warningText;
      }
      
      public function set warningText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._481019159warningText;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._481019159warningText = param1;
                  if(_loc4_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"warningText",_loc2_,param1));
         addr63:
      }
   }
}

