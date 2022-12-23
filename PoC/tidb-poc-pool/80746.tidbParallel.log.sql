select  
  subq_0.c8 as c0, 
  subq_0.c4 as c1, 
  subq_0.c7 as c2, 
  (select student_id2 from students)
     as c3, 
  5 as c4, 
  subq_0.c7 as c5, 
  case when (subq_0.c8 MOD
-- 815859315
 null) 
      or (case when null LIKE
-- 1067604223
 subq_0.c2 then null else null end
           <>
-- 1494041167
 subq_0.c1) then subq_0.c2 else subq_0.c2 end
     as c6, 
  subq_0.c8 as c7
from 
  (select  
        ref_5.student_id3 as c0, 
        ref_2.student_id4 as c1, 
        ref_0.xxxxxxxx as c2, 
        ref_7.student_id3 as c3, 
        ref_6.student_id as c4, 
        ref_5.student_id as c5, 
        (select student_id3 from students)
           as c6, 
        ref_4.student_id as c7, 
        ref_6.student_id as c8, 
        ref_2.student_id4 as c9
      from 
        students3 as ref_0
              inner join students3 as ref_1
                right join students3 as ref_2
                on (ref_2.ttt =
-- 691276274
 ref_2.xxxxxxxx)
              on (((1<>1)) 
                  and (ref_1.ttt is NULL))
            inner join students3 as ref_3
              inner join students as ref_4
              on ((1<>1))
            on (ref_2.ttt ^
-- 1351049773
 ref_0.ttt)
          right join students as ref_5
              right join students as ref_6
              on ((1<>1))
            right join students as ref_7
            on (null OR
-- 1357195540
 ref_6.student_id3)
          on ((1<>1))
      where VALUES
-- 1677930180
(
          ref_6.student_id) !=
-- 369618236
 ref_5.student_id) as subq_0
where ((coalesce(case when (null XOR
-- 1894120867
 subq_0.c5) 
            or (EXISTS (
              select  
                  subq_0.c3 as c0, 
                  ref_8.ttt as c1, 
                  ref_8.student_id4 as c2, 
                  ref_8.ttt as c3, 
                  ref_8.student_id4 as c4, 
                  ref_8.student_id4 as c5
                from 
                  students3 as ref_8
                where ref_8.xxxxxxxx <=
-- 1118791958
 subq_0.c9)) then (select ttt from students3)
             else (select ttt from students3)
             end
          ,
        case when null &&
-- 140497762
 subq_0.c0 then null else null end
          ) &
-- 648732992
 case when subq_0.c2 =
-- 1883016110
 subq_0.c2 then case when subq_0.c9 is NULL then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when subq_0.c9 is NULL then (select ttt from students3)
             else (select ttt from students3)
             end
           end
        ) 
    or ((1<>1))) 
  and (subq_0.c5 is not NULL)