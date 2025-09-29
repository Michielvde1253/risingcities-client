package net.bigpoint.cityrama.model.schoolBook.vo
{
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalSlotVo;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalDTO;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   
   public class SchoolBookVo
   {
      public var student:ProfessionalSlotVo;
      
      public var skillPointsLeft:int;
      
      public var skillPointsToAdd:int;
      
      public var duration:String;
      
      public var educationPointsAvailable:Boolean;
      
      public var dextroAvailable:Boolean;
      
      public var dextroCost:int;
      
      public var pointCost:int;
      
      public var progressInfo:TimerBarComponentVo;
      
      public var departmentData:SchoolBookDepartmentVo;
      
      public var educationIsFinished:Boolean = false;
      
      public var assignedProfessional:ProfessionalDTO;
      
      public var emergencyFeatureDisabled:Boolean;
      
      private var _attributes:Vector.<EducationAttributeVo>;
      
      public function SchoolBookVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      private static function sortAttributes(param1:EducationAttributeVo, param2:EducationAttributeVo) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§push(param1.configId);
            if(!_loc4_)
            {
               §§push(param2.configId);
               if(!_loc4_)
               {
                  §§goto(addr78);
               }
               addr60:
               if(§§pop() < §§pop())
               {
                  if(_loc3_ || Boolean(param2))
                  {
                     §§goto(addr68);
                  }
                  §§goto(addr78);
               }
               addr78:
               if(§§pop() > §§pop())
               {
                  if(_loc4_)
                  {
                     addr68:
                     §§push(-1);
                     if(_loc3_ || Boolean(param2))
                     {
                     }
                  }
                  §§goto(addr76);
               }
               else
               {
                  §§push(param1.configId);
               }
               return §§pop();
               §§push(0);
            }
            §§goto(addr60);
            §§push(param2.configId);
         }
         §§push(1);
         if(_loc3_)
         {
            return §§pop();
         }
         addr76:
         return §§pop();
      }
      
      public function get attributes() : Vector.<EducationAttributeVo>
      {
         return this._attributes;
      }
      
      public function set attributes(param1:Vector.<EducationAttributeVo>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._attributes = param1;
            if(_loc2_)
            {
            }
            §§goto(addr29);
         }
         this._attributes.sort(sortAttributes);
         addr29:
      }
   }
}

