select  
  ref_1.student_id as c0, 
  (select ttt from students3)
     as c1
from 
  (select  
          ref_0.student_id4 as c0
        from 
          students3 as ref_0
        where case when ref_0.xxxxxxxx ^
-- 40610537
 ref_0.xxxxxxxx then ref_0.student_id4 else ref_0.student_id4 end
             is not NULL) as subq_0
    left join students as ref_1
    on (case when (select ttt from students3)
               /
-- 841148365
 null then nullif((select ttt from students3)
              ,
            null) else nullif((select ttt from students3)
              ,
            null) end
           =
-- 1070575321
 null)
where (coalesce(MONTHNAME
-- 689155066
(
        JSON_TYPE
-- 190833023
(
          case when (select ttt from students3)
                 *
-- 112805732
 (select ttt from students3)
                 then null else null end
            )),
      (select ttt from students3)
        ) XOR
-- 1541027284
 nullif(BIT_LENGTH
-- 18400960
(
        coalesce(subq_0.c0,
          ref_1.student_id)),
      ref_1.student_id3)) 
  and (coalesce(VALUES
-- 571876647
(
        ref_1.student_id),
      case when (ref_1.student_id3 |
-- 1859031536
 (select xxxxxxxx from students3)
              ) 
          and (ref_1.student_id2 ||
-- 1959343768
 (select ttt from students3)
              ) then IFNULL
-- 699045063
(
          null,
          null) else IFNULL
-- 699045063
(
          null,
          null) end
        ) &
-- 1548233367
 ref_1.student_id)