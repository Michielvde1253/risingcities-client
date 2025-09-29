package net.bigpoint.cityrama.view.departmentBook.ui.components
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
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicPlusButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.skins.DynamicPlusButtonSkin;
   import net.bigpoint.cityrama.view.departmentBook.ui.skins.VScrollItemSkin;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class ProfessionalCharacteristicsComponent extends Group
   {
      private var _1271589544buyButton:DynamicPlusButton;
      
      private var _1790172313characterList:List;
      
      private var _1725723944informationLabel:LocaLabel;
      
      private var _1981812331operationAmountLabel:LocaLabel;
      
      private var _1451097651operationLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:IProfessionalCharacteristicsVo;
      
      private var _isDirty:Boolean;
      
      public function ProfessionalCharacteristicsComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_ || _loc1_)
            {
            }
            §§goto(addr48);
         }
         mx_internal::_document = this;
         if(_loc2_)
         {
            §§goto(addr48);
         }
         addr48:
         this.percentWidth = 100;
         if(_loc2_ || _loc1_)
         {
            this.mxmlContent = [this._ProfessionalCharacteristicsComponent_BriskImageDynaLib1_c(),this._ProfessionalCharacteristicsComponent_VGroup1_c()];
         }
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
            §§goto(addr42);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               addr42:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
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
      
      public function set data(param1:IProfessionalCharacteristicsVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_ || _loc2_)
               {
               }
               addr67:
               invalidateProperties();
            }
            §§goto(addr69);
         }
         this._isDirty = true;
         if(!(_loc3_ && _loc2_))
         {
            this._data = param1;
            if(_loc2_ || Boolean(this))
            {
            }
            addr69:
            return;
         }
         §§goto(addr67);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.commitProperties();
            §§goto(addr75);
         }
         this.fillContent();
         addr75:
         if(_loc1_)
         {
            §§push(Boolean(this._data));
            if(!_loc2_)
            {
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     §§pop();
                     if(_loc1_ || _loc2_)
                     {
                        §§push(this._isDirty);
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               addr60:
               if(§§pop())
               {
                  if(_loc1_ || _loc1_)
                  {
                     this._isDirty = false;
                     if(_loc1_)
                     {
                     }
                  }
               }
            }
            §§goto(addr60);
            §§push(§§pop());
         }
      }
      
      private function fillContent() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:int = 0;
         if(!_loc4_)
         {
            this.operationAmountLabel.text = this._data.operationsLeft.toString();
            if(_loc4_)
            {
            }
            addr44:
            this.operationLabel.toolTip = this.operationLabel.text;
            addr42:
            if(_loc3_ || Boolean(this))
            {
               this.informationLabel.text = LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.professional.information");
            }
            addr69:
            var _loc1_:ArrayCollection = new ArrayCollection();
            if(!_loc4_)
            {
               if(this._data.characteristicEntries.length)
               {
                  if(_loc3_ || _loc3_)
                  {
                     _loc2_ = 0;
                  }
               }
               this.characterList.dataProvider = _loc1_;
               if(_loc3_)
               {
                  addr129:
                  this.buyButton.toolTip = LocaUtils.getString("rcl.tooltips.departmentBook","rcl.tooltips.departmentBook.rehire");
               }
               return;
            }
            while(true)
            {
               if(_loc2_ < this._data.characteristicEntries.length)
               {
                  _loc1_.addItem(this._data.characteristicEntries[_loc2_]);
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     _loc2_++;
                     if(!_loc4_)
                     {
                        continue;
                     }
                  }
                  break;
               }
               if(_loc3_)
               {
               }
               §§goto(addr136);
               §§goto(addr123);
            }
            §§goto(addr129);
         }
         §§push(this.operationLabel);
         if(_loc3_ || Boolean(_loc1_))
         {
            §§pop().text = LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.professional.operations");
            if(_loc3_)
            {
               §§goto(addr42);
            }
            §§goto(addr69);
         }
         §§goto(addr44);
      }
      
      private function handleBuyOperation() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            dispatchEvent(new Event("buyOperation",true));
         }
      }
      
      private function _ProfessionalCharacteristicsComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_productionPopup_new";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr66);
         }
         _loc1_.dynaBmpSourceName = "quadrillepaper_newproduktion";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr66);
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _ProfessionalCharacteristicsComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               _loc1_.paddingTop = 20;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.paddingBottom = 20;
                  if(!_loc3_)
                  {
                     _loc1_.paddingLeft = 18;
                     if(_loc2_ || _loc3_)
                     {
                        _loc1_.width = 214;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr107);
                     }
                     addr104:
                     _loc1_.document = this;
                     §§goto(addr107);
                  }
               }
            }
            _loc1_.gap = 4;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr107);
         }
         _loc1_.mxmlContent = [this._ProfessionalCharacteristicsComponent_Group2_c(),this._ProfessionalCharacteristicsComponent_Group3_c(),this._ProfessionalCharacteristicsComponent_Group4_c()];
         if(_loc2_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
               }
            }
            addr107:
            return _loc1_;
         }
         §§goto(addr104);
      }
      
      private function _ProfessionalCharacteristicsComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.mxmlContent = [this._ProfessionalCharacteristicsComponent_HGroup1_c(),this._ProfessionalCharacteristicsComponent_LocaLabel1_i()];
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr70);
            }
            §§goto(addr67);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr67:
               _loc1_.document = this;
               §§goto(addr70);
            }
         }
         addr70:
         return _loc1_;
      }
      
      private function _ProfessionalCharacteristicsComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
            }
            §§goto(addr52);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_ || _loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               addr52:
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._ProfessionalCharacteristicsComponent_BriskImageDynaLib2_c(),this._ProfessionalCharacteristicsComponent_BriskImageDynaLib3_c(),this._ProfessionalCharacteristicsComponent_BriskImageDynaLib4_c()];
                  addr57:
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           addr85:
                           _loc1_.document = this;
                        }
                     }
                  }
               }
               return _loc1_;
            }
            §§goto(addr57);
         }
         §§goto(addr85);
      }
      
      private function _ProfessionalCharacteristicsComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_)
            {
            }
            §§goto(addr58);
         }
         _loc1_.dynaBmpSourceName = "bluemarker_small_left";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr58);
               }
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ProfessionalCharacteristicsComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr68);
         }
         _loc1_.dynaBmpSourceName = "bluemarker_small_middle";
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               §§goto(addr68);
            }
         }
         addr68:
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ProfessionalCharacteristicsComponent_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "bluemarker_small_right";
               if(_loc2_)
               {
               }
               addr63:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr63);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ProfessionalCharacteristicsComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.left = 8;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.styleName = "departmentSecurityLabel";
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               addr82:
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
                  addr99:
                  this.informationLabel = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr115);
            }
            §§goto(addr109);
         }
         _loc1_.maxDisplayedLines = 1;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.id = "informationLabel";
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr82);
                  }
                  addr109:
                  BindingManager.executeBindings(this,"informationLabel",this.informationLabel);
                  addr115:
                  return _loc1_;
               }
            }
         }
         §§goto(addr99);
      }
      
      private function _ProfessionalCharacteristicsComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.height = 100;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.mxmlContent = [this._ProfessionalCharacteristicsComponent_List1_i()];
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ProfessionalCharacteristicsComponent_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.left = 14;
                  if(_loc2_)
                  {
                     _loc1_.top = 4;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr126);
                  }
                  §§goto(addr83);
               }
               addr71:
               _loc1_.itemRenderer = this._ProfessionalCharacteristicsComponent_ClassFactory1_c();
               if(_loc2_)
               {
                  _loc1_.setStyle("horizontalScrollPolicy","off");
                  if(_loc2_)
                  {
                     addr83:
                     _loc1_.setStyle("skinClass",VScrollItemSkin);
                     if(!(_loc3_ && _loc3_))
                     {
                        _loc1_.id = "characterList";
                        if(!_loc3_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_ || _loc3_)
                              {
                              }
                           }
                        }
                        §§goto(addr126);
                     }
                     this.characterList = _loc1_;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr126);
                  }
               }
               §§goto(addr126);
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr83);
            }
            addr126:
            BindingManager.executeBindings(this,"characterList",this.characterList);
            return _loc1_;
         }
         _loc1_.focusEnabled = false;
         if(_loc2_ || _loc3_)
         {
            §§goto(addr71);
         }
         §§goto(addr83);
      }
      
      private function _ProfessionalCharacteristicsComponent_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_)
         {
            _loc1_.generator = ScrollTextItemRenderer;
         }
         return _loc1_;
      }
      
      private function _ProfessionalCharacteristicsComponent_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._ProfessionalCharacteristicsComponent_HGroup2_c(),this._ProfessionalCharacteristicsComponent_HGroup3_c()];
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _ProfessionalCharacteristicsComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               addr100:
               _loc1_.document = this;
            }
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.mxmlContent = [this._ProfessionalCharacteristicsComponent_BriskImageDynaLib5_c(),this._ProfessionalCharacteristicsComponent_BriskImageDynaLib6_c(),this._ProfessionalCharacteristicsComponent_BriskImageDynaLib7_c()];
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
               }
            }
            §§goto(addr100);
         }
         return _loc1_;
      }
      
      private function _ProfessionalCharacteristicsComponent_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr67);
         }
         _loc1_.dynaBmpSourceName = "bluemarker_small_left";
         if(!(_loc2_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr67:
         return _loc1_;
      }
      
      private function _ProfessionalCharacteristicsComponent_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "bluemarker_small_middle";
               if(_loc3_)
               {
               }
               §§goto(addr76);
            }
            addr73:
            _loc1_.document = this;
            §§goto(addr76);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            addr76:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _ProfessionalCharacteristicsComponent_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc3_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.dynaBmpSourceName = "bluemarker_small_right";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _ProfessionalCharacteristicsComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.paddingTop = 4;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  _loc1_.mxmlContent = [this._ProfessionalCharacteristicsComponent_LocaLabel2_i(),this._ProfessionalCharacteristicsComponent_LocaLabel3_i(),this._ProfessionalCharacteristicsComponent_DynamicPlusButton1_i()];
                  addr82:
                  if(_loc3_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                           addr115:
                           _loc1_.document = this;
                        }
                     }
                  }
               }
               _loc1_.paddingRight = -2;
               if(_loc3_)
               {
                  _loc1_.paddingLeft = 8;
                  if(_loc2_)
                  {
                  }
                  addr72:
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr82);
                  }
                  §§goto(addr115);
               }
            }
            return _loc1_;
         }
         _loc1_.gap = 5;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr72);
         }
         §§goto(addr82);
      }
      
      private function _ProfessionalCharacteristicsComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.left = 8;
               if(_loc2_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr83:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr98);
                  }
                  §§goto(addr93);
               }
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               addr93:
               this.operationLabel = _loc1_;
               if(_loc2_)
               {
               }
            }
            §§goto(addr98);
         }
         _loc1_.styleName = "departmentSecurityLabel";
         if(_loc2_ || _loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc2_)
            {
               _loc1_.id = "operationLabel";
               if(_loc3_)
               {
               }
               addr98:
               BindingManager.executeBindings(this,"operationLabel",this.operationLabel);
               return _loc1_;
            }
            §§goto(addr93);
         }
         §§goto(addr83);
      }
      
      private function _ProfessionalCharacteristicsComponent_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.styleName = "professionalOperationAmountLabel";
                  if(_loc3_)
                  {
                     _loc1_.maxDisplayedLines = 1;
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.id = "operationAmountLabel";
                        if(_loc3_)
                        {
                        }
                        addr89:
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr110);
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr89);
               }
            }
         }
         this.operationAmountLabel = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            BindingManager.executeBindings(this,"operationAmountLabel",this.operationAmountLabel);
         }
         addr110:
         return _loc1_;
      }
      
      private function _ProfessionalCharacteristicsComponent_DynamicPlusButton1_i() : DynamicPlusButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicPlusButton = new DynamicPlusButton();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 40;
            if(_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.iconImageName = "buy_button_icon";
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.iconLibName = "gui_resources_icons";
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     addr117:
                     this.buyButton = _loc1_;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  _loc1_.setStyle("skinClass",DynamicPlusButtonSkin);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.addEventListener("click",this.__buyButton_click);
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     addr100:
                     if(!_loc1_.document)
                     {
                        if(!_loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     §§goto(addr117);
                  }
               }
               BindingManager.executeBindings(this,"buyButton",this.buyButton);
            }
            §§goto(addr133);
         }
         _loc1_.id = "buyButton";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr100);
         }
         addr133:
         return _loc1_;
      }
      
      public function __buyButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.handleBuyOperation();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buyButton() : DynamicPlusButton
      {
         return this._1271589544buyButton;
      }
      
      public function set buyButton(param1:DynamicPlusButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1271589544buyButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
            }
            §§goto(addr67);
         }
         this._1271589544buyButton = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && _loc3_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buyButton",_loc2_,param1));
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get characterList() : List
      {
         return this._1790172313characterList;
      }
      
      public function set characterList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1790172313characterList;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"characterList",_loc2_,param1));
                  }
               }
            }
            §§goto(addr73);
         }
         this._1790172313characterList = param1;
         if(!_loc3_)
         {
            §§goto(addr54);
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get informationLabel() : LocaLabel
      {
         return this._1725723944informationLabel;
      }
      
      public function set informationLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1725723944informationLabel;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1725723944informationLabel = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"informationLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get operationAmountLabel() : LocaLabel
      {
         return this._1981812331operationAmountLabel;
      }
      
      public function set operationAmountLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1981812331operationAmountLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1981812331operationAmountLabel = param1;
                  if(_loc4_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"operationAmountLabel",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr54);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get operationLabel() : LocaLabel
      {
         return this._1451097651operationLabel;
      }
      
      public function set operationLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1451097651operationLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1451097651operationLabel = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"operationLabel",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
   }
}

