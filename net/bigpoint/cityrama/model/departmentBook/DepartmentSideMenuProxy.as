package net.bigpoint.cityrama.model.departmentBook
{
   import flash.events.Event;
   import mx.collections.ArrayList;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.architecturalBook.vo.SideMenueArchCategoryVO;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.friends.*;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.InfrastructureBuildingFieldObject;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoadServiceDynamic;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class DepartmentSideMenuProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "DepartmentSideMenuProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc2_)
      {
         NAME = "DepartmentSideMenuProxy";
      }
      
      private var _entriesAvailable:Boolean;
      
      private var _fld:FileRuntimeLoadServiceDynamic;
      
      private var _currentType:String;
      
      private var _playfieldObjectsProxy:PlayfieldObjectsProxy;
      
      public function DepartmentSideMenuProxy()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super(NAME,new ArrayList());
            if(!_loc2_)
            {
               this._fld = FileRuntimeLoadServiceDynamic.getInstance();
               if(_loc2_)
               {
               }
               §§goto(addr67);
            }
         }
         this._playfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         if(!(_loc2_ && _loc1_))
         {
            this._entriesAvailable = false;
            if(_loc1_)
            {
               §§goto(addr67);
            }
         }
         addr67:
         this.loadAssets();
      }
      
      private function loadAssets() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:Array = ["gui_popups_emergencyBook","gui_popups_paperPopup"];
         var _loc2_:String = "sideMenueDepartmentBookNotification";
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            this._fld = FileRuntimeLoadServiceDynamic.getInstance();
            if(!_loc3_)
            {
               §§push(this._fld);
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  §§push("gui_popups_paperPopup");
                  if(_loc4_)
                  {
                     §§push(§§pop().libAllReadyLoaded(§§pop()));
                     if(!_loc3_)
                     {
                        §§push(!§§pop());
                        if(_loc3_ && _loc3_)
                        {
                        }
                        addr73:
                        §§pop();
                        if(_loc4_)
                        {
                           addr104:
                           §§push(this._fld);
                           if(!(_loc3_ && Boolean(_loc2_)))
                           {
                              §§push("gui_popups_paperPopup");
                           }
                           §§pop().addEventListener(_loc2_,this.createEntries);
                           if(_loc4_ || Boolean(_loc2_))
                           {
                           }
                        }
                        §§push(this._fld);
                     }
                     if(!§§pop())
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           §§goto(addr73);
                        }
                     }
                     addr97:
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           §§push(this._fld);
                           if(!_loc3_)
                           {
                              §§goto(addr104);
                           }
                        }
                     }
                  }
                  §§push(§§pop().libAllReadyLoaded(§§pop()));
                  if(_loc4_)
                  {
                     §§push(!§§pop());
                  }
                  §§goto(addr97);
               }
               §§pop().checkSWFArrayLoaded(_loc1_,_loc2_);
            }
         }
      }
      
      private function createEntries(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:SideMenueArchCategoryVO = null;
         if(!(_loc3_ && _loc3_))
         {
            this._fld.removeEventListener("sideMenueNotification",this.createEntries);
         }
         _loc2_ = new SideMenueArchCategoryVO();
         if(_loc4_)
         {
            _loc2_.visual = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg1");
            if(!(_loc3_ && Boolean(this)))
            {
               _loc2_.visualActive = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg1_highlight");
               if(_loc4_ || Boolean(_loc2_))
               {
                  _loc2_.visualIcon = this._fld.getBitmap("gui_popups_emergencyBook","icon_firedepartment");
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr87);
            }
            _loc2_.selectionRing = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_highlight");
            if(_loc4_)
            {
               §§goto(addr87);
            }
         }
         _loc2_.enable = this.entryEnabled(_loc2_.type);
         if(!(_loc3_ && _loc3_))
         {
            addr87:
            _loc2_.type = ServerTagConstants.FIRE_DEPARTMENT;
            if(!_loc3_)
            {
               _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.booklayer.departmentBook"),String("rcl.booklayer.departmentBook.fireDepartmentTab"));
               if(_loc4_)
               {
               }
               §§goto(addr123);
            }
            this.entries.addItem(_loc2_);
            §§goto(addr123);
         }
         addr123:
         _loc2_ = new SideMenueArchCategoryVO();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc2_.visual = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg2");
            if(_loc4_)
            {
               _loc2_.visualActive = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg2_highlight");
               if(_loc4_ || Boolean(param1))
               {
                  _loc2_.visualIcon = this._fld.getBitmap("gui_popups_emergencyBook","icon_policedepartment");
                  if(_loc4_ || _loc3_)
                  {
                     _loc2_.selectionRing = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_highlight");
                     if(_loc3_ && Boolean(_loc2_))
                     {
                     }
                  }
                  _loc2_.type = ServerTagConstants.POLICE_DEPARTMENT;
                  if(_loc4_)
                  {
                     _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.booklayer.departmentBook"),String("rcl.booklayer.departmentBook.policeDepartmentTab"));
                     if(_loc4_)
                     {
                        _loc2_.enable = this.entryEnabled(_loc2_.type);
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr223);
         }
         this.entries.addItem(_loc2_);
         addr223:
         _loc2_ = new SideMenueArchCategoryVO();
         if(_loc4_)
         {
            _loc2_.visual = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg2");
            if(_loc4_ || Boolean(_loc2_))
            {
               _loc2_.visualActive = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_bg2_highlight");
               if(_loc4_ || Boolean(param1))
               {
                  _loc2_.visualIcon = this._fld.getBitmap("gui_popups_emergencyBook","icon_hospitaldepartment");
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr319:
                  this.entries.addItem(_loc2_);
                  if(!_loc3_)
                  {
                     addr325:
                     this._entriesAvailable = true;
                  }
               }
               _loc2_.selectionRing = this._fld.getBitmap("gui_popups_paperPopup","layer_categories_highlight");
               if(!_loc3_)
               {
                  _loc2_.type = ServerTagConstants.HOSPITAL;
                  if(!_loc3_)
                  {
                     _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.booklayer.departmentBook"),String("rcl.booklayer.departmentBook.hospitalDepartmentTab"));
                     if(_loc3_)
                     {
                     }
                     §§goto(addr325);
                  }
                  §§goto(addr319);
               }
            }
            §§goto(addr328);
         }
         _loc2_.enable = this.entryEnabled(_loc2_.type);
         if(_loc4_ || Boolean(this))
         {
            §§goto(addr319);
         }
         addr328:
      }
      
      private function entryEnabled(param1:String) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Vector.<InfrastructureBuildingFieldObject> = this._playfieldObjectsProxy.getInfrastructureBuildingByDepartmentTag(param1);
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_.length > 0)
            {
               if(!_loc3_)
               {
                  if(!_loc2_[0].billboardObjectVo.isUnderConstruction())
                  {
                     if(_loc4_)
                     {
                     }
                     §§goto(addr53);
                  }
               }
               §§push(true);
               if(_loc4_)
               {
                  return §§pop();
               }
               §§goto(addr53);
            }
         }
         addr53:
         false;
         return §§pop();
      }
      
      public function getIndexByType(param1:String) : uint
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:SideMenueArchCategoryVO = null;
         var _loc3_:* = 0;
         while(_loc3_ < this.entries.length)
         {
            _loc2_ = this.entries.getItemAt(_loc3_) as SideMenueArchCategoryVO;
            if(!(_loc4_ || Boolean(_loc2_)))
            {
               continue;
            }
            §§push(Boolean(_loc2_));
            if(!(_loc5_ && Boolean(param1)))
            {
               if(§§pop())
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     §§pop();
                     addr99:
                     if(!_loc5_)
                     {
                        §§push(_loc2_.type == param1);
                     }
                     §§push(_loc3_);
                     if(_loc4_)
                     {
                        addr97:
                        §§push(uint(§§pop() + 1));
                     }
                     _loc3_ = §§pop();
                     continue;
                  }
               }
            }
            if(§§pop())
            {
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  §§push(_loc3_);
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     return §§pop();
                  }
                  §§goto(addr97);
               }
            }
            §§goto(addr99);
         }
         return 0;
      }
      
      public function get entries() : ArrayList
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:SideMenueArchCategoryVO = null;
         for each(_loc1_ in super.data.source)
         {
            if(_loc4_)
            {
               _loc1_.enable = this.entryEnabled(_loc1_.type);
            }
         }
         return super.data as ArrayList;
      }
      
      public function addNewIconAt(param1:Array) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:SideMenueArchCategoryVO = null;
         for each(_loc2_ in this.entries.source)
         {
            if(_loc5_)
            {
               §§push(_loc2_);
               §§push(param1.indexOf(_loc2_.type) == -1);
               if(!(_loc6_ && Boolean(this)))
               {
                  §§push(!§§pop());
               }
               §§pop().isNew = §§pop();
            }
         }
      }
      
      public function get currentType() : String
      {
         return this._currentType;
      }
      
      public function set currentType(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._currentType = param1;
         }
      }
   }
}

