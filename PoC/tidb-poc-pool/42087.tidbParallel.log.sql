select  
  ref_0.student_id as c0, 
  ref_0.student_id as c1, 
  subq_0.c5 as c2, 
  subq_0.c1 as c3, 
  ref_0.student_id3 as c4
from 
  students as ref_0
    left join (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id3 as c1, 
          ref_2.xxxxxxxx as c2, 
          ref_2.xxxxxxxx as c3, 
          ref_1.student_id2 as c4, 
          ref_1.student_id3 as c5
        from 
          students as ref_1
            left join students3 as ref_2
            on (ref_1.student_id3 = ref_2.student_id4 )
        where ref_2.xxxxxxxx <>
-- 1057418418
 ref_2.xxxxxxxx) as subq_0
    on ((1<>1))
where (QUOTE
-- 1259076780
(
      nullif((select ttt from students3)
          ,
        (select ttt from students3)
          )) |
-- 19485054
 nullif(case when subq_0.c3 MOD
-- 2002495425
 (select ttt from students3)
             then case when subq_0.c2 &&
-- 631704567
 null then case when subq_0.c2 is NULL then null else null end
             else case when subq_0.c2 is NULL then null else null end
             end
           else case when subq_0.c2 &&
-- 631704567
 null then case when subq_0.c2 is NULL then null else null end
             else case when subq_0.c2 is NULL then null else null end
             end
           end
        ,
      case when subq_0.c3 XOR
-- 1930772757
 subq_0.c1 then VALUES
-- 6555366
(
          ref_0.student_id3) else VALUES
-- 6555366
(
          ref_0.student_id3) end
        )) 
  and (subq_0.c3 is not NULL)