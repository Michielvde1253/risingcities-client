package net.bigpoint.cityrama.model.departmentBook
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.emergencyLayer.EmergencyLayerProxy;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.DepartmentProfessionalDetailInfoVo;
   import net.bigpoint.cityrama.model.friends.vo.TabsVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class DepartmentTabProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "DepartmentTabProxy";
      
      public static const DEPARTMENT_INDEX:int = 0;
      
      public static const STYLE_TAB_DEPARTMENT:String = "departments";
      
      public static const STYLE_TAB_DEACTIVATE:String = "departmentDeactivate";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "DepartmentTabProxy";
         if(!_loc1_)
         {
            DEPARTMENT_INDEX = 0;
            if(_loc2_)
            {
            }
            addr38:
            STYLE_TAB_DEPARTMENT = "departments";
            if(_loc2_ || _loc1_)
            {
               STYLE_TAB_DEACTIVATE = "departmentDeactivate";
            }
         }
         §§goto(addr51);
      }
      
      public static const DEACTIVATE_INDEX:int = 1;
      
      if(_loc2_)
      {
         §§goto(addr38);
      }
      addr51:
      
      private var _tabs:ArrayCollection;
      
      private var _selectedIndex:int = -1;
      
      private var _displayedProfessional:DepartmentProfessionalDetailInfoVo;
      
      public function DepartmentTabProxy(param1:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super(NAME,param1);
            if(_loc4_)
            {
               this._tabs = new ArrayCollection();
            }
         }
         var _loc2_:TabsVo = new TabsVo();
         if(!_loc3_)
         {
            _loc2_.styleName = STYLE_TAB_DEPARTMENT;
            if(_loc4_ || _loc3_)
            {
               _loc2_.tabLabel = LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.departmentTab");
               if(_loc4_)
               {
               }
            }
            addr77:
            this._tabs.addItem(_loc2_);
            §§goto(addr81);
         }
         _loc2_.enabled = true;
         if(_loc4_ || _loc3_)
         {
            _loc2_.hasNews = false;
            if(_loc3_ && Boolean(param1))
            {
            }
            addr81:
            _loc2_ = new TabsVo();
            if(_loc4_ || _loc3_)
            {
               _loc2_.styleName = STYLE_TAB_DEACTIVATE;
               if(_loc3_)
               {
               }
               §§goto(addr131);
            }
            _loc2_.tabLabel = LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.deactivation.tab.capital");
            if(_loc4_ || Boolean(_loc2_))
            {
               _loc2_.enabled = true;
               if(!_loc3_)
               {
                  _loc2_.hasNews = false;
                  if(_loc4_)
                  {
                  }
                  §§goto(addr131);
               }
            }
            this._tabs.addItem(_loc2_);
            addr131:
            return;
         }
         §§goto(addr77);
      }
      
      public function get tabs() : ArrayCollection
      {
         return this._tabs;
      }
      
      public function set tabs(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._tabs = param1;
         }
      }
      
      public function get selectedIndex() : int
      {
         return this._selectedIndex;
      }
      
      public function set selectedIndex(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._selectedIndex = param1;
         }
      }
      
      public function set displayedProfessionalVo(param1:DepartmentProfessionalDetailInfoVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._displayedProfessional = param1;
            if(_loc2_)
            {
            }
            §§goto(addr26);
         }
         facade.sendNotification(ApplicationNotificationConstants.DEPARTMENT_PROFESIONAL_UPDATE,this._displayedProfessional);
         addr26:
      }
      
      public function updateDisplayedProfessional() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(this._displayedProfessional.profId);
         if(!(_loc3_ && _loc1_))
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         var _loc2_:EmergencyLayerProxy = facade.retrieveProxy(EmergencyLayerProxy.NAME) as EmergencyLayerProxy;
         if(!_loc3_)
         {
            this.displayedProfessionalVo = _loc2_.getDepartmentProfessionalDetailVoById(_loc1_);
         }
      }
      
      public function get displayedProfessionalVo() : DepartmentProfessionalDetailInfoVo
      {
         return this._displayedProfessional;
      }
   }
}

