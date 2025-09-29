package net.bigpoint.cityrama.model.detailViews.vo
{
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.model.departmentBook.vo.ProfessionalDepartmentSlotVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigSecurityGradeDTO;
   
   public class DepartmentDetailViewVo
   {
      private var _buildingId:Number;
      
      private var _gfxId:Number;
      
      private var _buildingLibName:String;
      
      private var _departmentGfxId:Number;
      
      private var _localeId:String;
      
      private var _headerIcon:String;
      
      private var _upgradeCurrentLevel:int;
      
      private var _emergencyCount:Number;
      
      private var _hasEnoughDD:Boolean;
      
      private var _upgradeCountTotal:Number;
      
      private var _upgradePrice:Number;
      
      private var _attributePoints:Number;
      
      private var _maxAttributePoints:Number;
      
      private var _upgradeMaxLevel:int;
      
      private var _upgradeNextLevel:int;
      
      private var _nextDepartmentDetail:DepartmentDetailViewVo;
      
      private var _upgradeReady:Boolean;
      
      private var _maxSlots:int;
      
      private var _currentSlots:int;
      
      private var _type:String;
      
      private var _professionalList:Vector.<ProfessionalDepartmentSlotVo>;
      
      private var _configSecurityGrades:Vector.<ConfigSecurityGradeDTO>;
      
      private var _thresholds:Dictionary;
      
      private var _buildingSizeX:Number;
      
      private var _buildingSizeY:Number;
      
      private var _userRcStock:Number;
      
      private var _upgradeInstaFinishRCCost:Number;
      
      public function DepartmentDetailViewVo(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super();
            if(_loc2_ || _loc2_)
            {
               this._buildingId = param1.id;
               if(!_loc3_)
               {
                  this._type = param1.type;
                  if(_loc2_ || Boolean(this))
                  {
                     this._gfxId = param1.gfxId;
                     if(!(_loc3_ && _loc3_))
                     {
                        this._buildingLibName = param1.libName;
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           this._departmentGfxId = param1.departmentGfxId;
                           if(_loc2_)
                           {
                           }
                           addr214:
                           this._nextDepartmentDetail = null;
                           if(_loc2_ || _loc2_)
                           {
                           }
                           §§goto(addr234);
                        }
                        this._buildingSizeX = param1.buildingSizeX;
                        if(!_loc3_)
                        {
                           addr230:
                           this._buildingSizeY = param1.buildingSizeY;
                        }
                        addr234:
                        return;
                     }
                     addr184:
                     this._maxSlots = param1.maxSlots;
                     if(_loc2_ || Boolean(param1))
                     {
                        addr195:
                        this._professionalList = param1.slotList;
                        if(!_loc3_)
                        {
                           this._configSecurityGrades = param1.configSecurityGrades;
                           if(!_loc3_)
                           {
                              §§goto(addr214);
                           }
                           §§goto(addr230);
                        }
                     }
                     §§goto(addr214);
                  }
                  this._thresholds = param1.thresholds;
                  if(_loc2_ || _loc3_)
                  {
                     this._localeId = param1.localeId;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     §§goto(addr214);
                  }
                  §§goto(addr230);
               }
               this._headerIcon = param1.headerIcon;
               if(!_loc3_)
               {
                  this._emergencyCount = param1.emergencyCount;
                  if(_loc2_)
                  {
                     this._attributePoints = param1.attributePoints;
                     if(!_loc3_)
                     {
                        this._maxAttributePoints = param1.maxAttributePoints;
                        if(_loc3_)
                        {
                        }
                     }
                     this._upgradeCurrentLevel = param1.upgradeCurrentLevel;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr214);
               }
               addr144:
               this._upgradeCountTotal = param1.upgradeCountTotal;
               if(!(_loc3_ && _loc3_))
               {
                  this._upgradePrice = param1.upgradePrice;
                  if(!_loc3_)
                  {
                     this._upgradeMaxLevel = param1.upgradeMaxLevel;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr214);
                  }
                  §§goto(addr230);
               }
               this._upgradeNextLevel = param1.upgradeNextLevel;
               if(_loc3_)
               {
               }
               §§goto(addr195);
            }
            addr173:
            this._currentSlots = param1.currentSlots;
            if(_loc2_ || Boolean(param1))
            {
               §§goto(addr184);
            }
            §§goto(addr230);
         }
         this._hasEnoughDD = param1.hasEnoughDD;
         if(_loc2_ || _loc3_)
         {
            §§goto(addr144);
         }
         §§goto(addr173);
      }
      
      public function get gfxId() : Number
      {
         return this._gfxId;
      }
      
      public function get localeId() : String
      {
         return this._localeId;
      }
      
      public function get upgradeCurrentLevel() : int
      {
         return this._upgradeCurrentLevel;
      }
      
      public function get emergencyCount() : Number
      {
         return this._emergencyCount;
      }
      
      public function get hasEnoughDD() : Boolean
      {
         return this._hasEnoughDD;
      }
      
      public function get upgradeCountTotal() : Number
      {
         return this._upgradeCountTotal;
      }
      
      public function get upgradePrice() : Number
      {
         return this._upgradePrice;
      }
      
      public function get upgradeMaxLevel() : int
      {
         return this._upgradeMaxLevel;
      }
      
      public function get upgradeNextLevel() : int
      {
         return this._upgradeNextLevel;
      }
      
      public function get upgradeReady() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this._upgradeCountTotal <= this._emergencyCount)
            {
               if(_loc1_ || Boolean(this))
               {
               }
               addr44:
            }
            else
            {
               this._upgradeReady = false;
            }
            §§goto(addr48);
         }
         this._upgradeReady = true;
         if(_loc1_ || Boolean(this))
         {
            §§goto(addr44);
         }
         addr48:
         return this._upgradeReady;
      }
      
      public function get nextDepartmentDetail() : DepartmentDetailViewVo
      {
         return this._nextDepartmentDetail;
      }
      
      public function set nextDepartmentDetail(param1:DepartmentDetailViewVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._nextDepartmentDetail = param1;
         }
      }
      
      public function get maxSlots() : int
      {
         return this._maxSlots;
      }
      
      public function get currentSlots() : int
      {
         return this._currentSlots;
      }
      
      public function get professionalList() : Vector.<ProfessionalDepartmentSlotVo>
      {
         return this._professionalList;
      }
      
      public function get headerIcon() : String
      {
         return this._headerIcon;
      }
      
      public function get type() : String
      {
         return this._type;
      }
      
      public function get configSecurityGrades() : Vector.<ConfigSecurityGradeDTO>
      {
         return this._configSecurityGrades;
      }
      
      public function get attributePoints() : Number
      {
         return this._attributePoints;
      }
      
      public function get maxAttributePoints() : Number
      {
         return this._maxAttributePoints;
      }
      
      public function get thresholds() : Dictionary
      {
         return this._thresholds;
      }
      
      public function get departmentGfxId() : Number
      {
         return this._departmentGfxId;
      }
      
      public function get buildingSizeX() : Number
      {
         return this._buildingSizeX;
      }
      
      public function get buildingSizeY() : Number
      {
         return this._buildingSizeY;
      }
      
      public function get buildingLibName() : String
      {
         return this._buildingLibName;
      }
      
      public function get buildingId() : Number
      {
         return this._buildingId;
      }
      
      public function get userRcStock() : Number
      {
         return this._userRcStock;
      }
      
      public function set userRcStock(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._userRcStock = param1;
         }
      }
      
      public function get upgradeInstaFinishRCCost() : Number
      {
         return this._upgradeInstaFinishRCCost;
      }
      
      public function set upgradeInstaFinishRCCost(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._upgradeInstaFinishRCCost = param1;
         }
      }
   }
}

