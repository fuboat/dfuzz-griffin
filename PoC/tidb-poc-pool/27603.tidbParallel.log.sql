select  
  ref_0.student_id3 as c0, 
  OCTET_LENGTH
-- 1029322037
(
    (select student_id4 from students3)
      ) as c1, 
  ref_0.student_id as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4, 
  nullif(subq_0.c1,
    coalesce(ref_0.student_id2,
      ref_0.student_id3)) as c5, 
  ref_0.student_id3 as c6, 
  least
-- 1115519640
(
    subq_0.c2,
    case when (null !=
-- 1804289383
 null) 
        or (ref_0.student_id3 is not NULL) then subq_0.c1 else subq_0.c1 end
      ) as c7, 
  subq_0.c0 as c8, 
  ref_0.student_id as c9, 
  subq_0.c1 as c10, 
  subq_0.c2 as c11
from 
  students as ref_0
    left join (select  
          ref_3.student_id4 as c0, 
          ref_2.student_id2 as c1, 
          ref_3.xxxxxxxx as c2
        from 
          students3 as ref_1
                left join students as ref_2
                on (ref_1.xxxxxxxx =
-- 1065311705
 ref_1.ttt)
              inner join students3 as ref_3
              on (((ref_1.xxxxxxxx %
-- 137806862
 ref_3.ttt) 
                    and (ref_2.student_id OR
-- 564325578
 ref_3.ttt)) 
                  and ((1<>1)))
            inner join students3 as ref_4
            on (ref_2.student_id3 = ref_4.student_id4 )
        where (1=1)) as subq_0
    on (subq_0.c0 is NULL)
where ((EXISTS (
      select  
          case when (select ttt from students3)
                 =
-- 1295166342
 ref_6.xxxxxxxx then ref_7.ttt else ref_7.ttt end
             as c0, 
          27 as c1, 
          ref_5.student_id as c2, 
          ref_6.student_id4 as c3, 
          ref_5.student_id3 as c4, 
          ref_7.student_id4 as c5, 
          ref_0.student_id3 as c6, 
          ref_5.student_id as c7, 
          20 as c8, 
          ref_6.xxxxxxxx as c9, 
          ref_5.student_id2 as c10, 
          subq_0.c1 as c11, 
          ref_7.xxxxxxxx as c12
        from 
          students as ref_5
            right join students3 as ref_6
              inner join students3 as ref_7
              on (ref_6.student_id4 = ref_7.student_id4 )
            on (ref_5.student_id is not NULL)
        where (ref_0.student_id is not NULL) 
          and ((select student_id4 from students3)
               is not NULL))) 
    or (case when (((subq_0.c1 ||
-- 937558955
 subq_0.c2) 
              or (EXISTS (
                select  
                    ref_0.student_id2 as c0
                  from 
                    students3 as ref_8
                  where ref_8.ttt MOD
-- 12260289
 ref_8.ttt))) 
            and ((1<>1))) 
          and (null |
-- 521035021
 subq_0.c0) then subq_0.c2 else subq_0.c2 end
         &
-- 1956297539
 case when subq_0.c1 is NULL then subq_0.c2 else subq_0.c2 end
        )) 
  or ((VALUES
-- 326127303
(
        subq_0.c2) >
-- 1046741222
 subq_0.c2) 
    and (((1<>1)) 
      and ((select ttt from students3)
           LIKE
-- 820697697
 ref_0.student_id2)))