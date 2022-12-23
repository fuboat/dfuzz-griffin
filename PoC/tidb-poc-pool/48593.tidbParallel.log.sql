select  
  nullif(JSON_REMOVE
-- 1451729086
(
      (select ttt from students3)
        ,
      44),
    subq_0.c3) as c0, 
  63 as c1
from 
  (select  
        case when ((1=1)) 
            and (((ref_0.xxxxxxxx <>
-- 1651945308
 ref_2.xxxxxxxx) 
                and (ref_6.xxxxxxxx is NULL)) 
              or ((ref_5.student_id3 !=
-- 1828209943
 ref_6.ttt) 
                or (ref_1.student_id2 ^
-- 1894120867
 ref_2.ttt))) then ref_5.student_id2 else ref_5.student_id2 end
           as c0, 
        ref_7.student_id2 as c1, 
        ref_1.student_id as c2, 
        ref_6.xxxxxxxx as c3
      from 
        students3 as ref_0
            left join students as ref_1
                  right join students3 as ref_2
                  on (EXISTS (
                      select  
                          ref_3.student_id3 as c0, 
                          ref_2.ttt as c1, 
                          ref_2.xxxxxxxx as c2, 
                          50 as c3, 
                          ref_1.student_id as c4, 
                          ref_2.xxxxxxxx as c5, 
                          ref_2.ttt as c6, 
                          ref_2.ttt as c7, 
                          ref_1.student_id3 as c8
                        from 
                          students as ref_3
                        where ref_2.student_id4 is NULL))
                inner join students as ref_4
                on (((1=1)) 
                    or (ref_4.student_id3 is NULL))
              inner join students as ref_5
              on ((ref_2.xxxxxxxx ||
-- 1772020847
 ref_2.ttt) 
                  and ((1<>1)))
            on ((1<>1))
          right join students3 as ref_6
            right join students as ref_7
            on (ref_6.ttt %
-- 647722663
 (select xxxxxxxx from students3)
                  )
          on (ref_5.student_id2 = ref_6.student_id4 )
      where ref_0.xxxxxxxx *
-- 535855657
 ref_4.student_id2) as subq_0
where case when case when null %
-- 1767261420
 (select student_id4 from students3)
             then subq_0.c3 else subq_0.c3 end
         <>
-- 1158366445
 VALUES
-- 121595380
(
        subq_0.c3) then SUBDATE
-- 1048536879
(
      subq_0.c2,
      subq_0.c2) else SUBDATE
-- 1048536879
(
      subq_0.c2,
      subq_0.c2) end
     /
-- 2033279397
 subq_0.c3