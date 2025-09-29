package net.bigpoint.cityrama.model.server.vo.server
{
   public class ProfessionalDTO
   {
      private var _id:Number;
      
      private var _buildingId:Number;
      
      private var _experience:uint;
      
      private var _lifetime:Number;
      
      private var _configSpecializationId:Number;
      
      private var _attributes:Vector.<ProfessionalAttributeDTO>;
      
      private var _gfxId:String;
      
      private var _gender:int;
      
      private var _name:int;
      
      private var _surname:int;
      
      private var _extendedCount:int;
      
      private var _canLevelUp:Boolean;
      
      private var _configSpecialisation:ConfigProfessionalSpecializationDTO;
      
      private var _possibleSpecialisationIdsByLevelUp:Vector.<Number>;
      
      private var _unspentSkillPoints:int;
      
      private var _traits:Vector.<ProfessionalTraitDTO>;
      
      public function ProfessionalDTO(param1:Object, param2:ConfigProfessionalSpecializationDTO)
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc3_:Object = null;
         var _loc4_:Number = NaN;
         var _loc5_:Object = null;
         if(!(_loc9_ && Boolean(param2)))
         {
            super();
            if(!_loc9_)
            {
               this._id = param1.pid;
               if(!(_loc9_ && Boolean(param1)))
               {
                  this._buildingId = param1.bid;
                  if(!(_loc9_ && Boolean(_loc3_)))
                  {
                     this._experience = param1.e;
                     if(_loc8_ || Boolean(this))
                     {
                     }
                  }
               }
               addr117:
               this._attributes = new Vector.<ProfessionalAttributeDTO>();
               addr123:
               var _loc6_:* = 0;
               var _loc7_:* = param1.a;
               loop0:
               while(true)
               {
                  §§push(§§hasnext(_loc7_,_loc6_));
                  if(!(_loc9_ && Boolean(_loc3_)))
                  {
                     if(§§pop())
                     {
                        _loc3_ = §§nextvalue(_loc6_,_loc7_);
                        if(_loc8_ || Boolean(param1))
                        {
                           this._attributes.push(new ProfessionalAttributeDTO(_loc3_));
                        }
                        continue;
                     }
                     if(_loc8_ || Boolean(param2))
                     {
                        if(!_loc9_)
                        {
                           if(!(_loc9_ && Boolean(_loc3_)))
                           {
                              this._possibleSpecialisationIdsByLevelUp = new Vector.<Number>();
                              if(_loc9_ && Boolean(param2))
                              {
                              }
                              addr272:
                              _loc6_ = 0;
                              if(!_loc9_)
                              {
                                 addr275:
                                 _loc7_ = param1.t;
                                 loop1:
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc7_,_loc6_));
                                    addr299:
                                    while(true)
                                    {
                                       if(!§§pop())
                                       {
                                          break loop1;
                                       }
                                       _loc5_ = §§nextvalue(_loc6_,_loc7_);
                                       if(_loc5_ != null)
                                       {
                                          if(!_loc9_)
                                          {
                                             this._traits.push(new ProfessionalTraitDTO(_loc5_));
                                          }
                                       }
                                       continue loop1;
                                    }
                                 }
                              }
                           }
                           §§push(0);
                           if(!(_loc9_ && Boolean(this)))
                           {
                              _loc6_ = §§pop();
                              if(!(_loc9_ && Boolean(this)))
                              {
                                 _loc7_ = param1.ssi;
                                 if(!(_loc9_ && Boolean(this)))
                                 {
                                    addr241:
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc7_,_loc6_));
                                       if(_loc8_)
                                       {
                                          break loop0;
                                       }
                                       break;
                                    }
                                    §§goto(addr299);
                                    addr241:
                                 }
                                 while(true)
                                 {
                                    this._possibleSpecialisationIdsByLevelUp.push(_loc4_);
                                    §§goto(addr241);
                                 }
                                 addr237:
                              }
                           }
                           §§goto(addr272);
                        }
                        if(!(_loc9_ && Boolean(param1)))
                        {
                           this._canLevelUp = param1.lu;
                           addr309:
                           if(!(_loc9_ && Boolean(_loc3_)))
                           {
                              this._unspentSkillPoints = param1.usp;
                              if(_loc9_ && Boolean(param2))
                              {
                              }
                           }
                           this._configSpecialisation = param2;
                        }
                        §§goto(addr341);
                     }
                     if(_loc8_)
                     {
                        if(!(_loc9_ && Boolean(_loc3_)))
                        {
                           this._traits = new Vector.<ProfessionalTraitDTO>();
                           if(_loc8_)
                           {
                              §§goto(addr272);
                           }
                           §§goto(addr309);
                        }
                        addr341:
                        return;
                     }
                     §§goto(addr275);
                  }
                  break;
               }
               while(true)
               {
                  if(!§§pop())
                  {
                     if(_loc8_ || Boolean(this))
                     {
                        §§goto(addr252);
                     }
                     §§goto(addr275);
                  }
                  else
                  {
                     _loc4_ = §§nextvalue(_loc6_,_loc7_);
                     if(!(_loc9_ && Boolean(_loc3_)))
                     {
                        §§goto(addr237);
                     }
                     §§goto(addr241);
                  }
               }
            }
            addr100:
            this._surname = param1.sn;
            if(!(_loc9_ && Boolean(_loc3_)))
            {
               addr111:
               this._extendedCount = param1.exc;
               if(_loc9_)
               {
               }
               §§goto(addr123);
            }
            §§goto(addr117);
         }
         this._lifetime = param1.l;
         if(_loc8_)
         {
            this._configSpecializationId = param1.csi;
            if(!_loc9_)
            {
               this._gfxId = param1.gfx;
               if(!(_loc9_ && Boolean(param1)))
               {
                  this._gender = param1.g;
                  if(_loc8_)
                  {
                     this._name = param1.n;
                     if(!_loc9_)
                     {
                        §§goto(addr100);
                     }
                  }
               }
               §§goto(addr111);
            }
         }
         §§goto(addr117);
      }
      
      public function get id() : Number
      {
         return this._id;
      }
      
      public function get experience() : uint
      {
         return this._experience;
      }
      
      public function get lifetime() : Number
      {
         return this._lifetime;
      }
      
      public function updateSpecialisation(param1:ConfigProfessionalSpecializationDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._configSpecialisation = param1;
            if(_loc2_ || Boolean(this))
            {
               this._configSpecializationId = param1.id;
            }
         }
      }
      
      public function get configSpecializationId() : Number
      {
         return this._configSpecializationId;
      }
      
      public function get attributes() : Vector.<ProfessionalAttributeDTO>
      {
         return this._attributes;
      }
      
      public function get gfxId() : String
      {
         return this._gfxId;
      }
      
      public function get gender() : int
      {
         return this._gender;
      }
      
      public function get name() : int
      {
         return this._name;
      }
      
      public function get surname() : int
      {
         return this._surname;
      }
      
      public function get configSpecialisation() : ConfigProfessionalSpecializationDTO
      {
         return this._configSpecialisation;
      }
      
      public function get buildingId() : Number
      {
         return this._buildingId;
      }
      
      public function get extendedCount() : int
      {
         return this._extendedCount;
      }
      
      public function get unspentSkillPoints() : int
      {
         return this._unspentSkillPoints;
      }
      
      public function set unspentSkillPoints(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._unspentSkillPoints = param1;
         }
      }
      
      public function set buildingId(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._buildingId = param1;
         }
      }
      
      public function get possibleSpecialisationIdsByLevelUp() : Vector.<Number>
      {
         return this._possibleSpecialisationIdsByLevelUp;
      }
      
      public function get canLevelUp() : Boolean
      {
         return this._canLevelUp;
      }
      
      public function set canLevelUp(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._canLevelUp = param1;
         }
      }
      
      public function get traits() : Vector.<ProfessionalTraitDTO>
      {
         return this._traits;
      }
   }
}

