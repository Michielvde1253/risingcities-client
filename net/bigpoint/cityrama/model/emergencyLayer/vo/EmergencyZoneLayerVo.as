package net.bigpoint.cityrama.model.emergencyLayer.vo
{
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   
   public class EmergencyZoneLayerVo
   {
      private var _flavourText:String;
      
      private var _maxSolvingPossibility:Number;
      
      private var _buildingLib:String;
      
      private var _buildingImage:String;
      
      private var _emergencyLib:String;
      
      private var _emergencyImage:String;
      
      private var _emergencySWF:String;
      
      private var _requiredPoliceGrade:int;
      
      private var _requiredFireGrade:int;
      
      private var _requiredHospitalGrade:int;
      
      private var _policeGrade:int;
      
      private var _fireGrade:int;
      
      private var _hospitalGrade:int;
      
      private var _timerData:TimerBarComponentVo;
      
      private var _showZoneLayer:Boolean;
      
      private var _grades:Vector.<GradeVo>;
      
      public function EmergencyZoneLayerVo(param1:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:GradeVo = null;
         if(!(_loc4_ && Boolean(param1)))
         {
            super();
            if(!(_loc4_ && Boolean(param1)))
            {
               this._flavourText = param1.flavour;
               if(_loc3_)
               {
               }
            }
            addr135:
            this._grades = new Vector.<GradeVo>();
            if(_loc3_ || _loc3_)
            {
               §§goto(addr148);
            }
            addr237:
            _loc2_ = new GradeVo();
            if(_loc3_)
            {
               _loc2_.locaID = "1110001";
               if(_loc3_)
               {
                  _loc2_.gfxID = 1110001;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
                  addr270:
                  this._grades.push(_loc2_);
                  §§goto(addr274);
               }
            }
            _loc2_.requiredGrade = this._requiredPoliceGrade;
            if(!_loc4_)
            {
               _loc2_.currentGrade = this._policeGrade;
               if(_loc4_)
               {
               }
               §§goto(addr274);
            }
            §§goto(addr270);
         }
         this._maxSolvingPossibility = param1.max;
         if(_loc3_ || Boolean(this))
         {
            this._buildingLib = param1.buildingLib;
            if(_loc3_ || Boolean(_loc2_))
            {
               this._buildingImage = param1.buildingImage;
               if(_loc3_ || Boolean(this))
               {
                  this._emergencyLib = param1.emergencyLib;
                  if(_loc4_)
                  {
                  }
                  §§goto(addr280);
               }
               this._emergencyImage = param1.emergencyImage;
               if(!_loc4_)
               {
                  this._emergencySWF = param1.emergencySWF;
                  if(_loc3_ || Boolean(this))
                  {
                     this._requiredPoliceGrade = param1.reqPolice;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr148);
                  }
                  this._requiredFireGrade = param1.reqFire;
                  if(_loc3_)
                  {
                     this._requiredHospitalGrade = param1.reqHospital;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr135);
               }
               this._policeGrade = param1.police;
               if(!(_loc4_ && Boolean(this)))
               {
                  this._fireGrade = param1.fire;
                  if(_loc3_)
                  {
                     this._hospitalGrade = param1.hospital;
                     if(_loc3_)
                     {
                     }
                  }
                  addr148:
                  §§push(this._requiredFireGrade);
                  if(!_loc4_)
                  {
                     §§goto(addr277);
                  }
                  §§push(0);
                  if(_loc3_ || Boolean(this))
                  {
                     if(§§pop() > §§pop())
                     {
                        if(_loc3_)
                        {
                        }
                        §§goto(addr280);
                     }
                     addr274:
                     §§goto(addr276);
                     §§push(this._requiredHospitalGrade);
                  }
                  addr277:
                  §§push(0);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(§§pop() > §§pop())
                     {
                        if(!(_loc4_ && _loc3_))
                        {
                           _loc2_ = new GradeVo();
                           if(_loc3_ || Boolean(this))
                           {
                              _loc2_.locaID = "1100001";
                              if(_loc3_)
                              {
                                 _loc2_.gfxID = 1100001;
                                 if(_loc4_ && _loc3_)
                                 {
                                 }
                                 addr207:
                                 _loc2_.currentGrade = this._fireGrade;
                                 if(_loc4_)
                                 {
                                 }
                              }
                              addr213:
                              this._grades.push(_loc2_);
                           }
                           _loc2_.requiredGrade = this._requiredFireGrade;
                           if(_loc3_)
                           {
                              §§goto(addr207);
                           }
                           §§goto(addr213);
                        }
                        addr280:
                        _loc2_ = new GradeVo();
                        if(_loc3_)
                        {
                           _loc2_.locaID = "1120001";
                           if(_loc4_ && Boolean(_loc2_))
                           {
                           }
                           §§goto(addr306);
                        }
                        _loc2_.gfxID = 1120001;
                        if(_loc3_ || Boolean(param1))
                        {
                           addr306:
                           _loc2_.requiredGrade = this._requiredHospitalGrade;
                           if(_loc3_)
                           {
                              _loc2_.currentGrade = this._hospitalGrade;
                              addr312:
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 this._grades.push(_loc2_);
                              }
                           }
                           §§goto(addr334);
                        }
                        §§goto(addr312);
                     }
                     §§push(this._requiredPoliceGrade);
                     if(_loc3_ || Boolean(param1))
                     {
                     }
                     addr276:
                     §§push(0);
                  }
                  if(§§pop() > §§pop())
                  {
                     if(_loc3_)
                     {
                        §§goto(addr280);
                     }
                     §§goto(addr340);
                  }
                  addr334:
                  this._timerData = param1.timer;
                  if(!_loc4_)
                  {
                     addr340:
                     this._showZoneLayer = param1.show;
                  }
                  return;
               }
               §§goto(addr135);
            }
            §§goto(addr340);
         }
         §§goto(addr237);
      }
      
      public function get flavourText() : String
      {
         return this._flavourText;
      }
      
      public function get maxSolvingPossibility() : Number
      {
         return this._maxSolvingPossibility;
      }
      
      public function get policeRequiredGrade() : int
      {
         return this._requiredPoliceGrade;
      }
      
      public function get fireRequiredGrade() : int
      {
         return this._requiredFireGrade;
      }
      
      public function get hospitalRequiredGrade() : int
      {
         return this._requiredHospitalGrade;
      }
      
      public function get timerData() : TimerBarComponentVo
      {
         return this._timerData;
      }
      
      public function get buildingLib() : String
      {
         return this._buildingLib;
      }
      
      public function get buildingImage() : String
      {
         return this._buildingImage;
      }
      
      public function get emergencyLib() : String
      {
         return this._emergencyLib;
      }
      
      public function get emergencyImage() : String
      {
         return this._emergencyImage;
      }
      
      public function get policeGrade() : int
      {
         return this._policeGrade;
      }
      
      public function get fireGrade() : int
      {
         return this._fireGrade;
      }
      
      public function get hospitalGrade() : int
      {
         return this._hospitalGrade;
      }
      
      public function get showZoneLayer() : Boolean
      {
         return this._showZoneLayer;
      }
      
      public function get grades() : Vector.<GradeVo>
      {
         return this._grades;
      }
      
      public function get emergencySWF() : String
      {
         return this._emergencySWF;
      }
   }
}

