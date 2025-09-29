package net.bigpoint.cityrama.view.emergencyBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.GradeVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.SeparatorItemRenderer;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   
   public class DepartmentTaskItemRenderer extends SeparatorItemRenderer
   {
      private var _1836954358baseImage:BriskImageDynaLib;
      
      private var _133200872checkMarkBackgroundImage:BriskImageDynaLib;
      
      private var _880103014checkMarkImage:BriskImageDynaLib;
      
      private var _453556521departmentImage:BriskImageDynaLib;
      
      private var _1732829925separator:BriskImageDynaLib;
      
      private var _909318622statusLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _dataIsDirty:Boolean = false;
      
      private var _data:GradeVo;
      
      public function DepartmentTaskItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(!(_loc2_ && Boolean(this)))
               {
                  this.width = 450;
                  if(_loc1_)
                  {
                     this.height = 48;
                     if(_loc1_)
                     {
                     }
                  }
               }
               this.autoDrawBackground = false;
               if(_loc1_ || _loc1_)
               {
               }
            }
            this.mxmlContent = [this._DepartmentTaskItemRenderer_Group1_c(),this._DepartmentTaskItemRenderer_BriskImageDynaLib6_i()];
            if(_loc2_ && _loc1_)
            {
            }
            §§goto(addr86);
         }
         this.addEventListener("creationComplete",this.___DepartmentTaskItemRenderer_SeparatorItemRenderer1_creationComplete);
         addr86:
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
                  if(_loc2_ || Boolean(this))
                  {
                     return;
                  }
               }
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            invalidateProperties();
            if(_loc3_ || _loc3_)
            {
               §§push(this.separator);
               if(_loc3_)
               {
                  §§push(true);
                  if(_loc3_ || Boolean(param1))
                  {
                     §§pop().visible = §§pop();
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  addr67:
                  §§pop().includeInLayout = §§pop();
               }
               addr66:
               §§goto(addr67);
               §§push(true);
            }
            §§goto(addr66);
            §§push(this.separator);
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            super.data = param1;
            if(!_loc3_)
            {
               if(!RandomUtilities.isEqual(this._data,param1))
               {
                  if(_loc2_)
                  {
                     this._dataIsDirty = true;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               §§goto(addr66);
            }
            this._data = param1 as GradeVo;
            if(_loc3_)
            {
            }
            §§goto(addr66);
         }
         invalidateProperties();
         addr66:
      }
      
      override protected function commitProperties() : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc1_:* = false;
         var _loc2_:* = null;
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:* = null;
         if(!_loc6_)
         {
            super.commitProperties();
            if(!(_loc6_ && _loc1_))
            {
               §§push(this._dataIsDirty);
               if(_loc7_ || Boolean(_loc3_))
               {
                  if(§§pop())
                  {
                     if(_loc7_)
                     {
                        this._dataIsDirty = false;
                        if(_loc7_ || _loc1_)
                        {
                        }
                     }
                     addr281:
                     addr283:
                     §§push(ResourceManager.getInstance().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.status")));
                     if(_loc7_ || Boolean(this))
                     {
                        addr297:
                        §§push(§§pop());
                        if(_loc6_ && Boolean(this))
                        {
                        }
                        addr326:
                        _loc5_ = §§pop().replace("{0}",_loc4_).replace("{1}",_loc2_).replace("{2}",_loc3_);
                        addr316:
                        if(_loc7_ || Boolean(this))
                        {
                           addr336:
                           this.statusLabel.text = _loc5_;
                           addr334:
                        }
                     }
                     _loc5_ = §§pop();
                     §§push(_loc5_);
                     if(_loc7_)
                     {
                        §§goto(addr316);
                     }
                     §§goto(addr326);
                  }
                  §§goto(addr338);
               }
               addr68:
               _loc1_ = §§pop();
               if(!_loc6_)
               {
                  §§push(this.baseImage);
                  if(!(_loc6_ && Boolean(this)))
                  {
                     addr87:
                     if(!_loc1_)
                     {
                        §§push("batchbase_red");
                     }
                     §§pop().dynaBmpSourceName = §§pop();
                     if(_loc7_)
                     {
                     }
                     §§push(ResourceManager.getInstance());
                     if(!_loc6_)
                     {
                        addr247:
                        §§push(§§pop().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.department." + this._data.locaID)));
                        if(_loc7_ || _loc1_)
                        {
                           §§push(§§pop());
                           if(!(_loc6_ && _loc1_))
                           {
                              _loc4_ = §§pop();
                              if(!(_loc6_ && Boolean(_loc3_)))
                              {
                                 §§goto(addr281);
                              }
                              addr338:
                              return;
                           }
                           §§goto(addr281);
                        }
                        §§goto(addr326);
                     }
                     §§goto(addr283);
                  }
                  §§push("batchbase_green");
                  if(_loc6_)
                  {
                  }
                  §§goto(addr87);
               }
               addr123:
               §§push(this.checkMarkImage);
               if(!_loc6_)
               {
                  addr139:
                  if(!_loc1_)
                  {
                     §§push("checkmark_gray");
                  }
                  §§pop().dynaBmpSourceName = §§pop();
                  if(_loc7_)
                  {
                     §§push(this.checkMarkBackgroundImage);
                     if(!(_loc6_ && Boolean(this)))
                     {
                        addr158:
                        if(!_loc1_)
                        {
                           §§push("options_bg_off");
                        }
                        §§pop().dynaBmpSourceName = §§pop();
                        if(_loc7_)
                        {
                           this.departmentImage.dynaBmpSourceName = this._data.gfxID.toString();
                           if(_loc7_)
                           {
                              §§push(ResourceManager.getInstance());
                              if(_loc7_ || Boolean(_loc3_))
                              {
                                 §§push(§§pop().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.grade." + this._data.requiredGrade)));
                                 if(!(_loc6_ && Boolean(_loc3_)))
                                 {
                                    §§push(§§pop());
                                    if(!(_loc6_ && Boolean(_loc3_)))
                                    {
                                       _loc2_ = §§pop();
                                       if(!_loc6_)
                                       {
                                          §§push(ResourceManager.getInstance());
                                          if(!_loc6_)
                                          {
                                             §§push(§§pop().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.grade." + this._data.currentGrade)));
                                             if(!(_loc6_ && Boolean(_loc3_)))
                                             {
                                                §§push(§§pop());
                                                if(_loc7_)
                                                {
                                                   _loc3_ = §§pop();
                                                   if(_loc7_)
                                                   {
                                                   }
                                                }
                                                §§goto(addr297);
                                             }
                                          }
                                          §§goto(addr281);
                                       }
                                    }
                                 }
                                 §§goto(addr297);
                              }
                              §§goto(addr247);
                           }
                           §§goto(addr281);
                        }
                        §§goto(addr87);
                     }
                     §§push("options_bg_on");
                     if(_loc7_)
                     {
                     }
                     §§goto(addr158);
                  }
                  §§goto(addr334);
               }
               §§push("checkmark_green");
               if(_loc7_ || Boolean(_loc2_))
               {
               }
               §§goto(addr139);
            }
            §§push(this.statusLabel);
            if(_loc7_)
            {
               if(_loc1_)
               {
                  if(_loc6_ && Boolean(_loc2_))
                  {
                  }
                  §§goto(addr336);
               }
               else
               {
                  §§push("emergencyDepartmentBoxDeacitveLabel");
               }
               addr115:
               §§pop().styleName = §§pop();
               addr114:
               if(!(_loc6_ && Boolean(_loc2_)))
               {
                  §§goto(addr123);
               }
               §§goto(addr336);
            }
            §§push("emergencyDepartmentBoxAcitveLabel");
            if(_loc7_ || Boolean(_loc2_))
            {
               §§push(§§pop());
            }
            else
            {
               §§goto(addr114);
            }
            §§goto(addr115);
         }
         §§goto(addr68);
         §§push(this._data.currentGrade >= this._data.requiredGrade);
      }
      
      private function _DepartmentTaskItemRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._DepartmentTaskItemRenderer_HGroup1_c()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr64);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr64:
         return _loc1_;
      }
      
      private function _DepartmentTaskItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.horizontalAlign = "left";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.paddingRight = 5;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.mxmlContent = [this._DepartmentTaskItemRenderer_Group2_c(),this._DepartmentTaskItemRenderer_LocaLabel1_i(),this._DepartmentTaskItemRenderer_Group3_c()];
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _DepartmentTaskItemRenderer_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._DepartmentTaskItemRenderer_BriskImageDynaLib1_i(),this._DepartmentTaskItemRenderer_BriskImageDynaLib2_i()];
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _DepartmentTaskItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "batchbase_red";
               if(_loc3_)
               {
               }
               addr89:
               BindingManager.executeBindings(this,"baseImage",this.baseImage);
               §§goto(addr95);
            }
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
               _loc1_.bottom = 0;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.id = "baseImage";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc3_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
               }
            }
            addr95:
            return _loc1_;
         }
         this.baseImage = _loc1_;
         if(_loc2_ && _loc3_)
         {
         }
         §§goto(addr89);
      }
      
      private function _DepartmentTaskItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaSWFFileName = "gui_ui_emergencyDepartmentsIcons";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaLibName = "small_badges";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc2_)
                  {
                     _loc1_.verticalCenter = -4;
                     if(_loc2_)
                     {
                     }
                  }
                  _loc1_.id = "departmentImage";
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               addr109:
               BindingManager.executeBindings(this,"departmentImage",this.departmentImage);
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.document = this;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr109);
            }
            this.departmentImage = _loc1_;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr109);
            }
         }
         return _loc1_;
      }
      
      private function _DepartmentTaskItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "emergencyDepartmentBoxLabel";
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr85);
               }
               addr79:
               BindingManager.executeBindings(this,"statusLabel",this.statusLabel);
               §§goto(addr85);
            }
            _loc1_.id = "statusLabel";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr85);
               }
            }
            §§goto(addr79);
         }
         this.statusLabel = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr79);
         }
         addr85:
         return _loc1_;
      }
      
      private function _DepartmentTaskItemRenderer_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._DepartmentTaskItemRenderer_BriskImageDynaLib3_c(),this._DepartmentTaskItemRenderer_BriskImageDynaLib4_i(),this._DepartmentTaskItemRenderer_BriskImageDynaLib5_i()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _DepartmentTaskItemRenderer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_optionsPopup";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr86);
            }
            §§goto(addr78);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaBmpSourceName = "options_frame";
            if(_loc2_ || Boolean(this))
            {
               addr78:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
               §§goto(addr86);
            }
         }
         addr86:
         return _loc1_;
      }
      
      private function _DepartmentTaskItemRenderer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_optionsPopup";
            if(_loc2_ || _loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc3_)
                  {
                     _loc1_.dynaBmpSourceName = "options_bg_off";
                     if(!_loc3_)
                     {
                        _loc1_.id = "checkMarkBackgroundImage";
                        if(_loc2_)
                        {
                        }
                        §§goto(addr83);
                     }
                  }
                  addr73:
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§goto(addr83);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr73);
               }
            }
            §§goto(addr83);
         }
         BindingManager.executeBindings(this,"checkMarkBackgroundImage",this.checkMarkBackgroundImage);
         addr83:
         this.checkMarkBackgroundImage = _loc1_;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _DepartmentTaskItemRenderer_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "checkmark_gray";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc2_)
                  {
                  }
                  addr88:
                  this.checkMarkImage = _loc1_;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr98:
                     BindingManager.executeBindings(this,"checkMarkImage",this.checkMarkImage);
                  }
               }
               §§goto(addr104);
            }
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.id = "checkMarkImage";
            if(_loc2_)
            {
            }
            §§goto(addr98);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr98);
            }
            addr104:
            return _loc1_;
         }
         §§goto(addr88);
      }
      
      private function _DepartmentTaskItemRenderer_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_taskline";
               if(_loc3_)
               {
                  _loc1_.width = 450;
                  if(_loc3_)
                  {
                     _loc1_.bottom = 3;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.id = "separator";
                        if(_loc3_ || Boolean(this))
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_)
                              {
                              }
                           }
                           addr84:
                           this.separator = _loc1_;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
               addr89:
               BindingManager.executeBindings(this,"separator",this.separator);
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
      
      public function ___DepartmentTaskItemRenderer_SeparatorItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get baseImage() : BriskImageDynaLib
      {
         return this._1836954358baseImage;
      }
      
      public function set baseImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1836954358baseImage;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1836954358baseImage = param1;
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
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"baseImage",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get checkMarkBackgroundImage() : BriskImageDynaLib
      {
         return this._133200872checkMarkBackgroundImage;
      }
      
      public function set checkMarkBackgroundImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._133200872checkMarkBackgroundImage;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._133200872checkMarkBackgroundImage = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"checkMarkBackgroundImage",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get checkMarkImage() : BriskImageDynaLib
      {
         return this._880103014checkMarkImage;
      }
      
      public function set checkMarkImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._880103014checkMarkImage;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._880103014checkMarkImage = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"checkMarkImage",_loc2_,param1));
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get departmentImage() : BriskImageDynaLib
      {
         return this._453556521departmentImage;
      }
      
      public function set departmentImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._453556521departmentImage;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._453556521departmentImage = param1;
                  if(_loc4_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"departmentImage",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr60);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get separator() : BriskImageDynaLib
      {
         return this._1732829925separator;
      }
      
      public function set separator(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1732829925separator;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr67);
         }
         this._1732829925separator = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && _loc3_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"separator",_loc2_,param1));
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get statusLabel() : LocaLabel
      {
         return this._909318622statusLabel;
      }
      
      public function set statusLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._909318622statusLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._909318622statusLabel = param1;
                  if(_loc4_ || _loc3_)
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"statusLabel",_loc2_,param1));
         addr68:
      }
   }
}

