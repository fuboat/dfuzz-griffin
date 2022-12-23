select  
  ref_7.student_id3 as c0, 
  subq_1.c3 as c1
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.ttt as c1, 
          ref_0.ttt as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.ttt as c4, 
          ref_0.ttt as c5
        from 
          students3 as ref_0
        where (1<>1)) as subq_0
    right join (select  
            24 as c0, 
            ref_1.student_id as c1, 
            ref_2.student_id as c2, 
            ref_1.student_id as c3, 
            ref_2.student_id2 as c4
          from 
            students as ref_1
              right join students as ref_2
              on (EXISTS (
                  select  
                      ref_2.student_id as c0
                    from 
                      students3 as ref_3
                    where ref_3.xxxxxxxx =
-- 711645630
 ref_3.xxxxxxxx))
          where ((1=1)) 
            and (EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_2.student_id as c1
                from 
                  students3 as ref_4
                where ref_4.ttt AND
-- 739273303
 ref_4.xxxxxxxx))) as subq_1
      inner join students3 as ref_5
          left join students as ref_6
          on (ref_5.ttt &
-- 2001100545
 ref_6.student_id3)
        inner join students as ref_7
        on (ref_6.student_id2 is not NULL)
      on (EXISTS (
          select  
              ref_8.student_id4 as c0, 
              ref_5.ttt as c1, 
              ref_8.xxxxxxxx as c2, 
              ref_7.student_id3 as c3
            from 
              students3 as ref_8
            where (select xxxxxxxx from students3)
                 &&
-- 498777856
 ref_6.student_id))
    on ((1<>1))
where case when (subq_1.c4 is NULL) 
      or (subq_0.c4 <>
-- 1973387981
 VALUES
-- 1612071710
(
          ref_6.student_id)) then ref_7.student_id3 else ref_7.student_id3 end
     is NULL